/* =========================================================
   NORTHERN CS LTD - ADMIN DASHBOARD
   Supabase Authentication & Management
========================================================= */

(() => {
    "use strict";

    const config = window.NCS_CONFIG || {};

    const configured =
        config.SUPABASE_URL &&
        config.SUPABASE_ANON_KEY &&
        window.supabase;

    const db = configured
        ? window.supabase.createClient(
            config.SUPABASE_URL,
            config.SUPABASE_ANON_KEY
        )
        : null;

    const $ = (selector) => document.querySelector(selector);

    const $$ = (selector) =>
        [...document.querySelectorAll(selector)];

    const state = {
        user: null,
        products: [],
        categories: [],
        faqs: [],
        enquiries: [],
        settings: {}
    };

    const escapeHTML = (value) =>
        String(value ?? "").replace(/[&<>"']/g, char => ({
            "&": "&amp;",
            "<": "&lt;",
            ">": "&gt;",
            '"': "&quot;",
            "'": "&#39;"
        })[char]);

    const slugify = (value) =>
        String(value)
            .toLowerCase()
            .trim()
            .replace(/[^a-z0-9]+/g, "-")
            .replace(/^-|-$/g, "");

    function message(element, text, type = "") {
        if (!element) return;

        element.textContent = text;
        element.className = "message " + type;
    }

    function setButtonLoading(button, loading, text) {
        if (!button) return;

        button.disabled = loading;

        if (loading) {
            button.dataset.originalText = button.textContent;
            button.textContent = text || "Please wait...";
        } else {
            button.textContent =
                button.dataset.originalText || text;
        }
    }


    /* =====================================================
       SUPABASE CONFIGURATION
    ===================================================== */

    if (!db) {
        $("#loginMessage").textContent =
            "Supabase configuration is missing. Check config.js.";
        $("#loginButton").disabled = true;
        return;
    }


    /* =====================================================
       AUTHENTICATION
    ===================================================== */

    let passwordRecoveryInProgress = false;

    function showAuthView(viewId) {
        $("#loginForm").hidden = viewId !== "login";
        $("#forgotPasswordView").hidden = viewId !== "forgot";
        $("#recoveryPasswordView").hidden = viewId !== "recovery";
        $(".login-heading").hidden = viewId !== "login";
        $("#loginMessage").textContent = "";
    }

    db.auth.onAuthStateChange((event) => {
        if (event === "PASSWORD_RECOVERY") {
            passwordRecoveryInProgress = true;
            $("#loginSection").hidden = false;
            $("#adminDashboard").hidden = true;
            showAuthView("recovery");
        } else if (event === "SIGNED_OUT" && !passwordRecoveryInProgress) {
            $("#adminDashboard").hidden = true;
            $("#loginSection").hidden = false;
            showAuthView("login");
        }
    });

    $("#forgotPasswordLink").addEventListener("click", () => {
        $("#forgotPasswordEmail").value = $("#loginEmail").value.trim();
        message($("#forgotPasswordMessage"), "");
        showAuthView("forgot");
    });

    $$("[data-back-login]").forEach(button => {
        button.addEventListener("click", () => showAuthView("login"));
    });

    $("#forgotPasswordForm").addEventListener("submit", async event => {
        event.preventDefault();
        const button = $("#sendResetButton");
        const email = $("#forgotPasswordEmail").value.trim();
        message($("#forgotPasswordMessage"), "");
        setButtonLoading(button, true, "Sending reset link...");

        try {
            const redirectTo = `${window.location.origin}/admin.html`;
            const { error } = await db.auth.resetPasswordForEmail(email, { redirectTo });
            if (error) throw error;
            message(
                $("#forgotPasswordMessage"),
                "If this email belongs to an administrator account, a reset link has been sent. Check your inbox and spam folder.",
                "success"
            );
        } catch (error) {
            message($("#forgotPasswordMessage"), error.message || "Could not send reset email.", "error");
        } finally {
            setButtonLoading(button, false);
        }
    });

    $("#recoveryPasswordForm").addEventListener("submit", async event => {
        event.preventDefault();
        const password = $("#recoveryNewPassword").value;
        const confirmPassword = $("#recoveryConfirmPassword").value;
        const button = $("#saveRecoveryPasswordButton");

        if (password.length < 8) {
            return message($("#recoveryPasswordMessage"), "Use at least 8 characters.", "error");
        }
        if (password !== confirmPassword) {
            return message($("#recoveryPasswordMessage"), "The passwords do not match.", "error");
        }

        setButtonLoading(button, true, "Updating password...");
        try {
            const { error } = await db.auth.updateUser({ password });
            if (error) throw error;

            passwordRecoveryInProgress = false;
            await db.auth.signOut();
            event.currentTarget.reset();
            showAuthView("login");
            message($("#loginMessage"), "Your password has been updated. Sign in with your new password.", "success");
        } catch (error) {
            message($("#recoveryPasswordMessage"), error.message || "Could not update password.", "error");
        } finally {
            setButtonLoading(button, false);
        }
    });

    async function verifyAdmin(user) {

        const { data: profile, error } = await db
            .from("profiles")
            .select("role")
            .eq("id", user.id)
            .maybeSingle();

        if (error) {
            throw new Error(
                "Could not verify administrator access: " +
                error.message
            );
        }

        if (!profile || profile.role !== "admin") {
            await db.auth.signOut();

            throw new Error(
                "This account is not authorised as an administrator."
            );
        }

        return true;
    }


    async function showDashboard(user) {

        await verifyAdmin(user);

        state.user = user;

        $("#loginSection").hidden = true;
        $("#adminDashboard").hidden = false;

        $("#adminEmail").textContent = user.email || "Administrator";

        await refreshData();

        showSection("dashboard");
        updateStatistics();
    }


    $("#loginForm").addEventListener("submit", async event => {

        event.preventDefault();

        const email = $("#loginEmail").value.trim();
        const password = $("#loginPassword").value;

        const button = $("#loginButton");

        message($("#loginMessage"), "");

        setButtonLoading(button, true, "Signing in...");

        try {

            const { data, error } = await db.auth.signInWithPassword({
                email,
                password
            });

            if (error) throw error;

            await showDashboard(data.user);

        } catch (error) {

            message(
                $("#loginMessage"),
                error.message || "Login failed.",
                "error"
            );

            if (error.message.includes("not authorised")) {
                await db.auth.signOut();
            }

        } finally {

            setButtonLoading(button, false);

        }

    });


    $("#logoutButton").addEventListener("click", async () => {
        if (!confirm("Are you sure you want to sign out?")) return;

        const button = $("#logoutButton");
        const originalButtonMarkup = button.innerHTML;
        button.disabled = true;
        button.textContent = "Signing out...";

        try {
            const { error } = await db.auth.signOut();
            if (error) throw error;

            state.user = null;
            $("#adminDashboard").hidden = true;
            $("#loginSection").hidden = false;
            $("#loginForm").reset();
            showAuthView("login");
            message($("#loginMessage"), "You have been signed out successfully.", "success");
        } catch (error) {
            console.error("Sign out failed:", error);
            alert(error.message || "Unable to sign out. Please try again.");
        } finally {
            button.innerHTML = originalButtonMarkup;
            button.disabled = false;
        }
    });


    /* =====================================================
       AUTH SESSION RESTORE
    ===================================================== */

    async function restoreSession() {

        if (passwordRecoveryInProgress) {
            showAuthView("recovery");
            return;
        }

        const { data, error } = await db.auth.getSession();

        if (error) {
            console.error(error);
            return;
        }

        if (data.session) {

            try {

                await showDashboard(data.session.user);

            } catch (error) {

                console.error(error);

                await db.auth.signOut();

                $("#adminDashboard").hidden = true;
                $("#loginSection").hidden = false;

                message(
                    $("#loginMessage"),
                    error.message,
                    "error"
                );

            }

        }

    }


    /* =====================================================
       NAVIGATION
    ===================================================== */

    function showSection(section) {

        const validSections = [
            "dashboard",
            "products",
            "categories",
            "settings",
            "faqs",
            "enquiries",
            "account"
        ];

        if (!validSections.includes(section)) return;

        $$(".content-section").forEach(item => {
            item.hidden = true;
        });

        const target = $("#section-" + section);

        if (target) target.hidden = false;

        $$(".menu-item").forEach(button => {
            button.classList.toggle(
                "active",
                button.dataset.section === section
            );
        });

        const titles = {
            dashboard: "Dashboard",
            products: "Product Management",
            categories: "Category Management",
            settings: "Website Settings",
            faqs: "Chatbot FAQs",
            enquiries: "Customer Enquiries",
            account: "Account Settings"
        };

        $("#pageTitle").textContent = titles[section];

    }


    $$("[data-section]").forEach(button => {

        button.addEventListener("click", () => {

            const section = button.dataset.section;

            showSection(section);

            if (section === "products") renderProducts();
            if (section === "categories") renderCategories();
            if (section === "faqs") renderFAQs();
            if (section === "enquiries") renderEnquiries();

        });

    });


    /* =====================================================
       MODALS
    ===================================================== */

    function openModal(id) {
        const modal = $("#" + id);

        if (modal) modal.hidden = false;
    }

    function closeModal(id) {
        const modal = $("#" + id);

        if (modal) modal.hidden = true;
    }


    $$("[data-close]").forEach(button => {

        button.addEventListener("click", () => {
            closeModal(button.dataset.close);
        });

    });


    $$(".modal").forEach(modal => {

        modal.addEventListener("click", event => {

            if (event.target === modal) {
                modal.hidden = true;
            }

        });

    });


    /* =====================================================
       LOAD DATABASE DATA
    ===================================================== */

    async function refreshData() {

        try {

            const results = await Promise.all([

                db.from("products")
                    .select("*, categories(name)")
                    .order("created_at", { ascending: false }),

                db.from("categories")
                    .select("*")
                    .order("sort_order"),

                db.from("faqs")
                    .select("*")
                    .order("sort_order"),

                db.from("site_settings")
                    .select("*")
                    .eq("id", 1)
                    .maybeSingle(),

                db.from("enquiries")
                    .select("*")
                    .order("created_at", { ascending: false })

            ]);

            const [products, categories, faqs, settings, enquiries] =
                results;

            for (const result of results) {
                if (result.error) {
                    throw result.error;
                }
            }

            state.products = products.data || [];
            state.categories = categories.data || [];
            state.faqs = faqs.data || [];
            state.settings = settings.data || {};
            state.enquiries = enquiries.data || [];

            updateStatistics();

        } catch (error) {

            console.error("Database loading error:", error);

            alert(
                "Could not load dashboard information: " +
                error.message
            );

            throw error;

        }

    }


    /* =====================================================
       DASHBOARD STATISTICS
    ===================================================== */

    function updateStatistics() {

        $("#totalProducts").textContent =
            state.products.length;

        $("#totalCategories").textContent =
            state.categories.length;

        $("#totalEnquiries").textContent =
            state.enquiries.length;

        $("#totalFaqs").textContent =
            state.faqs.filter(faq => faq.is_active).length;

    }


    /* =====================================================
       IMAGE UPLOAD
    ===================================================== */

    async function uploadImage(file) {

        if (!file) return null;

        if (!file.type.startsWith("image/")) {
            throw new Error("Please select an image file.");
        }

        if (file.size > 7 * 1024 * 1024) {
            throw new Error("Image must be smaller than 7 MB.");
        }

        const extension =
            file.name.split(".").pop().toLowerCase();

        const path =
            `${Date.now()}-${crypto.randomUUID()}.${extension}`;

        const { error } = await db.storage
            .from("product-images")
            .upload(path, file, {
                upsert: false,
                contentType: file.type
            });

        if (error) throw error;

        const { data } = db.storage
            .from("product-images")
            .getPublicUrl(path);

        return data.publicUrl;

    }


    /* =====================================================
       PRODUCT MANAGEMENT
    ===================================================== */

    function populateCategorySelects() {

        const options = state.categories.map(category => `
            <option value="${escapeHTML(category.id)}">
                ${escapeHTML(category.name)}
            </option>
        `).join("");

        $("#productCategory").innerHTML =
            '<option value="">Select Category</option>' + options;

        $("#productCategoryFilter").innerHTML =
            '<option value="">All Categories</option>' + options;

    }


    function renderProducts() {

        populateCategorySelects();

        const search =
            $("#productSearch").value.toLowerCase().trim();

        const category =
            $("#productCategoryFilter").value;

        const products = state.products.filter(product => {

            const matchesSearch =
                `${product.name} ${product.description || ""} ${product.brand || ""}`
                    .toLowerCase()
                    .includes(search);

            const matchesCategory =
                !category ||
                String(product.category_id) === String(category);

            return matchesSearch && matchesCategory;

        });

        $("#productsTableBody").innerHTML = products.length

            ? products.map(product => `

                <tr>

                    <td>
                        ${
                            product.image_url
                            ? `<img src="${escapeHTML(product.image_url)}"
                                alt=""
                                width="48"
                                height="48"
                                style="object-fit:cover;border-radius:6px">`
                            : "—"
                        }
                    </td>

                    <td>${escapeHTML(product.name)}</td>

                    <td>${escapeHTML(product.categories?.name || "—")}<small style="display:block;color:#8a744b">${escapeHTML(product.subcategory || "")}</small></td>

                    <td>${escapeHTML(product.pack_size || "—")}</td>

                    <td>
                        ${product.is_published ? "Published" : "Hidden"}
                    </td>

                    <td>
                        <button data-edit-product="${escapeHTML(product.id)}">
                            Edit
                        </button>

                        <button data-delete-product="${escapeHTML(product.id)}">
                            Delete
                        </button>
                    </td>

                </tr>

            `).join("")

            : '<tr><td colspan="6">No products found.</td></tr>';


        $$("[data-edit-product]").forEach(button => {

            button.onclick = () => {

                const product = state.products.find(
                    item => String(item.id) === button.dataset.editProduct
                );

                if (product) editProduct(product);

            };

        });


        $$("[data-delete-product]").forEach(button => {

            button.onclick = () => {
                deleteProduct(button.dataset.deleteProduct);
            };

        });

    }


    function editProduct(product = null) {

        $("#productForm").reset();

        $("#productId").value = product?.id || "";

        $("#productModalTitle").textContent =
            product ? "Edit Product" : "Add Product";

        $("#productName").value = product?.name || "";

        $("#productCategory").value =
            product?.category_id || "";

        $("#productSubcategory").value =
            product?.subcategory || "";

        $("#productDescription").value =
            product?.description || "";

        $("#productPackSize").value =
            product?.pack_size || "";

        $("#productPublished").checked =
            product?.is_published !== false;

        message($("#productMessage"), "");

        openModal("productModal");

    }


    $("#addProductButton").addEventListener("click", () => {
        editProduct();
    });


    $("#productSearch").addEventListener("input", renderProducts);

    $("#productCategoryFilter").addEventListener("change", renderProducts);


    $("#productForm").addEventListener("submit", async event => {

        event.preventDefault();

        const button = event.submitter;

        setButtonLoading(button, true, "Saving...");

        try {

            const id = $("#productId").value;

            const existing = state.products.find(
                product => String(product.id) === String(id)
            );

            const name = $("#productName").value.trim();

            const categoryId = $("#productCategory").value;

            if (!categoryId) {
                throw new Error("Please select a category.");
            }

            let imageUrl = existing?.image_url || null;

            const file = $("#productImage").files[0];

            if (file) {
                message($("#productMessage"), "Uploading image...");
                imageUrl = await uploadImage(file);
            }

            const payload = {

                name,

                slug: existing?.slug ||
                    `${slugify(name)}-${Date.now()}`,

                category_id: categoryId,

                subcategory:
                    $("#productSubcategory").value.trim() || null,

                description:
                    $("#productDescription").value.trim() || null,

                pack_size:
                    $("#productPackSize").value.trim() || null,

                image_url: imageUrl,

                is_published:
                    $("#productPublished").checked

            };

            const result = id

                ? await db.from("products")
                    .update(payload)
                    .eq("id", id)

                : await db.from("products")
                    .insert(payload);

            if (result.error) throw result.error;

            await refreshData();

            renderProducts();

            closeModal("productModal");

            alert("Product saved successfully.");

        } catch (error) {

            message(
                $("#productMessage"),
                error.message,
                "error"
            );

        } finally {

            setButtonLoading(button, false);

        }

    });


    async function deleteProduct(id) {

        if (!confirm("Are you sure you want to delete this product?")) {
            return;
        }

        const { error } = await db
            .from("products")
            .delete()
            .eq("id", id);

        if (error) {
            alert(error.message);
            return;
        }

        await refreshData();

        renderProducts();

    }


    /* =====================================================
       CATEGORY MANAGEMENT
    ===================================================== */

    function renderCategories() {

        $("#categoriesTableBody").innerHTML =
            state.categories.length

            ? state.categories.map(category => `

                <tr>

                    <td>${escapeHTML(category.name)}</td>

                    <td>
                        ${category.is_active ? "Active" : "Hidden"}
                    </td>

                    <td>

                        <button data-edit-category="${escapeHTML(category.id)}">
                            Edit
                        </button>

                        <button data-delete-category="${escapeHTML(category.id)}">
                            Delete
                        </button>

                    </td>

                </tr>

            `).join("")

            : '<tr><td colspan="3">No categories found.</td></tr>';


        $$("[data-edit-category]").forEach(button => {

            button.onclick = () => {

                const category = state.categories.find(
                    item => String(item.id) === button.dataset.editCategory
                );

                if (category) editCategory(category);

            };

        });


        $$("[data-delete-category]").forEach(button => {

            button.onclick = () => {
                deleteCategory(button.dataset.deleteCategory);
            };

        });

    }


    function editCategory(category = null) {

        $("#categoryForm").reset();

        $("#categoryId").value = category?.id || "";

        $("#categoryModalTitle").textContent =
            category ? "Edit Category" : "Add Category";

        $("#categoryName").value =
            category?.name || "";

        message($("#categoryMessage"), "");

        openModal("categoryModal");

    }


    $("#addCategoryButton").addEventListener("click", () => {
        editCategory();
    });


    $("#categoryForm").addEventListener("submit", async event => {

        event.preventDefault();

        const button = event.submitter;

        setButtonLoading(button, true, "Saving...");

        try {

            const id = $("#categoryId").value;

            const existing = state.categories.find(
                item => String(item.id) === String(id)
            );

            const name = $("#categoryName").value.trim();

            const payload = {

                name,

                slug: existing?.slug || slugify(name)

            };

            const result = id

                ? await db.from("categories")
                    .update(payload)
                    .eq("id", id)

                : await db.from("categories")
                    .insert({
                        ...payload,
                        sort_order: state.categories.length + 1,
                        is_active: true
                    });

            if (result.error) throw result.error;

            await refreshData();

            renderCategories();

            populateCategorySelects();

            closeModal("categoryModal");

            alert("Category saved successfully.");

        } catch (error) {

            message(
                $("#categoryMessage"),
                error.message,
                "error"
            );

        } finally {

            setButtonLoading(button, false);

        }

    });


    async function deleteCategory(id) {

        const hasProducts = state.products.some(
            product => String(product.category_id) === String(id)
        );

        if (hasProducts) {

            alert(
                "This category contains products. Move those products to another category before deleting it."
            );

            return;

        }

        if (!confirm("Delete this category?")) return;

        const { error } = await db
            .from("categories")
            .delete()
            .eq("id", id);

        if (error) {
            alert(error.message);
            return;
        }

        await refreshData();

        renderCategories();

    }


    /* =====================================================
       WEBSITE SETTINGS
    ===================================================== */

    async function loadSettings() {

        const settings = state.settings;

        $("#settingCompanyName").value =
            settings.company_name || "";

        $("#settingPhonePrimary").value =
            settings.phone_primary || "";

        $("#settingPhoneSecondary").value =
            settings.phone_secondary || "";

        $("#settingContactNames").value =
            settings.contact_names || "";

        $("#settingAddress").value =
            settings.address || "";

        $("#settingHeroTitle").value =
            settings.hero_title || "";

        $("#settingHeroText").value =
            settings.hero_text || "";

        $("#settingAboutText").value =
            settings.about_text || "";

        $("#settingHeroImageUrl").value =
            settings.hero_image_url || "";

        $("#settingAboutImageUrl").value =
            settings.about_image_url || "";

        $("#settingLogoUrl").value =
            settings.logo_url || "";

        $("#settingBrandPrimary").value =
            settings.brand_primary || "";

        $("#settingBrandAccent").value =
            settings.brand_accent || "";

    }


    $("#settingsForm").addEventListener("submit", async event => {

        event.preventDefault();

        const button = event.submitter;

        setButtonLoading(button, true, "Saving...");

        try {

            const payload = {

                id: 1,

                company_name: $("#settingCompanyName").value,

                phone_primary: $("#settingPhonePrimary").value,

                phone_secondary: $("#settingPhoneSecondary").value,

                contact_names: $("#settingContactNames").value,

                address: $("#settingAddress").value,

                hero_title: $("#settingHeroTitle").value,

                hero_text: $("#settingHeroText").value,

                about_text: $("#settingAboutText").value,

                hero_image_url: $("#settingHeroImageUrl").value,

                about_image_url: $("#settingAboutImageUrl").value,

                logo_url: $("#settingLogoUrl").value,

                brand_primary: $("#settingBrandPrimary").value,

                brand_accent: $("#settingBrandAccent").value,

                updated_at: new Date().toISOString()

            };

            const { error } = await db
                .from("site_settings")
                .upsert(payload);

            if (error) throw error;

            await refreshData();

            message(
                $("#settingsMessage"),
                "Website settings saved successfully.",
                "success"
            );

        } catch (error) {

            message(
                $("#settingsMessage"),
                error.message,
                "error"
            );

        } finally {

            setButtonLoading(button, false);

        }

    });


    /* =====================================================
       ADMINISTRATOR PASSWORD CHANGE
    ===================================================== */

    $("#changePasswordForm").addEventListener("submit", async event => {
        event.preventDefault();

        const currentPassword = $("#currentAdminPassword").value;
        const newPassword = $("#newAdminPassword").value;
        const confirmPassword = $("#confirmAdminPassword").value;
        const button = $("#changeAdminPasswordButton");

        if (newPassword.length < 8) {
            return message($("#changePasswordMessage"), "Use at least 8 characters for the new password.", "error");
        }
        if (newPassword !== confirmPassword) {
            return message($("#changePasswordMessage"), "The new passwords do not match.", "error");
        }
        if (newPassword === currentPassword) {
            return message($("#changePasswordMessage"), "Choose a password different from your current password.", "error");
        }

        setButtonLoading(button, true, "Verifying password...");
        message($("#changePasswordMessage"), "");

        try {
            const { error: verifyError } = await db.auth.signInWithPassword({
                email: state.user.email,
                password: currentPassword
            });
            if (verifyError) {
                throw new Error("Your current password is incorrect. Please try again.");
            }

            const { error } = await db.auth.updateUser({ password: newPassword });
            if (error) throw error;

            event.currentTarget.reset();
            message($("#changePasswordMessage"), "Your administrator password has been changed successfully.", "success");
        } catch (error) {
            message($("#changePasswordMessage"), error.message || "Could not change password.", "error");
        } finally {
            setButtonLoading(button, false);
        }
    });


    /* =====================================================
       FAQ MANAGEMENT
    ===================================================== */

    function renderFAQs() {

        $("#faqsTableBody").innerHTML =
            state.faqs.length

            ? state.faqs.map(faq => `

                <tr>

                    <td>${escapeHTML(faq.question)}</td>

                    <td>${escapeHTML(faq.answer)}</td>

                    <td>
                        ${faq.is_active ? "Active" : "Hidden"}
                    </td>

                    <td>

                        <button data-edit-faq="${escapeHTML(faq.id)}">
                            Edit
                        </button>

                        <button data-delete-faq="${escapeHTML(faq.id)}">
                            Delete
                        </button>

                    </td>

                </tr>

            `).join("")

            : '<tr><td colspan="4">No FAQs found.</td></tr>';


        $$("[data-edit-faq]").forEach(button => {

            button.onclick = () => {

                const faq = state.faqs.find(
                    item => String(item.id) === button.dataset.editFaq
                );

                if (faq) editFAQ(faq);

            };

        });


        $$("[data-delete-faq]").forEach(button => {

            button.onclick = () => {
                deleteFAQ(button.dataset.deleteFaq);
            };

        });

    }


    function editFAQ(faq = null) {

        $("#faqForm").reset();

        $("#faqId").value = faq?.id || "";

        $("#faqModalTitle").textContent =
            faq ? "Edit FAQ" : "Add FAQ";

        $("#faqQuestion").value =
            faq?.question || "";

        $("#faqAnswer").value =
            faq?.answer || "";

        $("#faqKeywords").value =
            faq?.keywords || "";

        $("#faqActive").checked =
            faq?.is_active !== false;

        message($("#faqMessage"), "");

        openModal("faqModal");

    }


    $("#addFaqButton").addEventListener("click", () => {
        editFAQ();
    });


    $("#faqForm").addEventListener("submit", async event => {

        event.preventDefault();

        const button = event.submitter;

        setButtonLoading(button, true, "Saving...");

        try {

            const id = $("#faqId").value;

            const payload = {

                question: $("#faqQuestion").value.trim(),

                answer: $("#faqAnswer").value.trim(),

                keywords: $("#faqKeywords").value.trim(),

                is_active: $("#faqActive").checked

            };

            const result = id

                ? await db.from("faqs")
                    .update(payload)
                    .eq("id", id)

                : await db.from("faqs")
                    .insert({
                        ...payload,
                        sort_order: state.faqs.length + 1
                    });

            if (result.error) throw result.error;

            await refreshData();

            renderFAQs();

            closeModal("faqModal");

            alert("FAQ saved successfully.");

        } catch (error) {

            message(
                $("#faqMessage"),
                error.message,
                "error"
            );

        } finally {

            setButtonLoading(button, false);

        }

    });


    async function deleteFAQ(id) {

        if (!confirm("Delete this FAQ?")) return;

        const { error } = await db
            .from("faqs")
            .delete()
            .eq("id", id);

        if (error) {
            alert(error.message);
            return;
        }

        await refreshData();

        renderFAQs();

    }


    /* =====================================================
       CUSTOMER ENQUIRIES
    ===================================================== */

    function renderEnquiries() {

        $("#enquiriesTableBody").innerHTML =
            state.enquiries.length

            ? state.enquiries.map(enquiry => `

                <tr>

                    <td>${escapeHTML(enquiry.name)}</td>

                    <td>
                        <a href="tel:${escapeHTML(enquiry.phone)}">
                            ${escapeHTML(enquiry.phone)}
                        </a>
                    </td>

                    <td>${escapeHTML(enquiry.message)}</td>

                    <td>

                        <select data-enquiry-status="${escapeHTML(enquiry.id)}">

                            <option value="new"
                                ${enquiry.status === "new" ? "selected" : ""}>
                                New
                            </option>

                            <option value="in progress"
                                ${enquiry.status === "in progress" ? "selected" : ""}>
                                In Progress
                            </option>

                            <option value="closed"
                                ${enquiry.status === "closed" ? "selected" : ""}>
                                Closed
                            </option>

                        </select>

                    </td>

                    <td>
                        ${enquiry.created_at
                            ? new Date(enquiry.created_at).toLocaleDateString()
                            : "—"}
                    </td>

                </tr>

            `).join("")

            : '<tr><td colspan="5">No customer enquiries yet.</td></tr>';


        $$("[data-enquiry-status]").forEach(select => {

            select.addEventListener("change", async () => {

                const { error } = await db
                    .from("enquiries")
                    .update({
                        status: select.value
                    })
                    .eq("id", select.dataset.enquiryStatus);

                if (error) {

                    alert(error.message);

                    await refreshData();

                    renderEnquiries();

                } else {

                    await refreshData();

                    updateStatistics();

                }

            });

        });

    }


    /* =====================================================
       INITIALISE DASHBOARD
    ===================================================== */

    async function initialise() {

        const hashParams = new URLSearchParams(window.location.hash.replace(/^#/, ""));
        if (hashParams.get("type") === "recovery") {
            passwordRecoveryInProgress = true;
            showAuthView("recovery");
        }

        await restoreSession();

    }


    initialise();

})();

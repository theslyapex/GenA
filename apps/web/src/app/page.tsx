const features = [
  { number: "۰۱", title: "مدیریت محصولات", detail: "اطلاعات و تصاویر محصولاتت را یک‌بار ثبت کن." },
  { number: "۰۲", title: "استودیوی محتوا", detail: "پوستر، استوری و تصاویر تبلیغاتی بساز." },
  { number: "۰۳", title: "متن هوشمند", detail: "کپشن و توضیحات محصول متناسب با فروشگاهت تولید کن." },
];

export default function HomePage() {
  return (
    <main className="shell">
      <nav className="topbar">
        <a className="brand" href="#" aria-label="GenA home"><span className="brand-mark">G<span>A</span></span><span>GenA</span></a>
        <span className="nav-caption">GENERATION ALPHA</span>
        <a className="login-link" href="#workspace">ورود به فضای کاری <span>↗</span></a>
      </nav>

      <section className="hero">
        <div className="eyebrow"><span className="pulse" /> نسل تازه‌ای از تولید محتوای فروشگاهی</div>
        <h1>محصولت را معرفی کن،<br /><span>محتوای حرفه‌ای بساز.</span></h1>
        <p className="intro">GenA ابزار یکپارچه فروشگاه‌های آنلاین برای ساخت تصاویر تبلیغاتی، پوستر، استوری و متن‌های آماده انتشار است.</p>
        <div className="hero-actions">
          <a className="primary-button" href="#workspace">شروع ساخت محتوا <span>←</span></a>
          <a className="secondary-button" href="#features">آشنایی با امکانات</a>
        </div>
        <div className="preview" id="workspace">
          <div className="preview-head"><div><i /><i /><i /></div><span>GENA / CONTENT STUDIO</span><b>فضای کاری شما</b></div>
          <div className="preview-body">
            <aside className="preview-side"><div className="mini-logo">GA</div><span className="side-active">نمای کلی</span><span>محصولات</span><span>استودیوی محتوا</span><span>قالب‌ها</span><span>اعتبار من</span></aside>
            <div className="preview-main">
              <div className="welcome"><div><small>فضای کاری فروشگاه</small><h2>سلام، خوش اومدی!</h2><p>برای شروع، اولین محصولت رو اضافه کن.</p></div><div className="add-product">＋ <span>افزودن محصول</span></div></div>
              <div className="stat-grid"><div><small>محصولات ثبت‌شده</small><strong>۰</strong></div><div><small>محتواهای ساخته‌شده</small><strong>۰</strong></div><div><small>اعتبار باقی‌مانده</small><strong>—</strong></div></div>
              <div className="empty-studio"><div className="spark">✳</div><strong>اینجا محتوای فروشگاهت ساخته می‌شه</strong><span>محصولت رو اضافه کن تا اولین طرح تبلیغاتی رو بسازیم.</span></div>
            </div>
          </div>
        </div>
      </section>

      <section className="features" id="features"><div className="section-heading"><small>GENA WORKSPACE</small><h2>همه ابزارهای محتوای فروشگاه،<br />در یک فضای کاری.</h2></div><div className="feature-grid">{features.map((feature) => <article className="feature" key={feature.number}><span>{feature.number}</span><h3>{feature.title}</h3><p>{feature.detail}</p></article>)}</div></section>
      <footer><span>GenA · Generation Alpha</span><span>ساخته‌شده برای نسل جدید فروش آنلاین</span></footer>
    </main>
  );
}

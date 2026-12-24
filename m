Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CFF6606A320
	for <linux-phy@archiver.kernel.org>; Thu, 24 Dec 2026 11:16:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ViEhr5UY;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rJNuVahy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=feEwtIsOdjj7AxeDP5EfYieHoAmzY2le5Fzvit5lpbE=; b=ViEhr5UYJ77oZjGkYstGShJDwJ
	DLn9XbMjcQq4FqX92AkFPhPG/Xw7sKYs5YyPIAZsGWHZa8PUuS2UEu1LVYIdZLzA4IPKdgEU4OKzY
	mi0Rx2UAJnTOmL+zgcyYJ70jyd7SDO/BrG51p6SHuU2YK0PSSjOj2lAnlF0jGdecynNpgtfWkm5ej
	X2D3CUCwEh0e18dpCLU6yAkZ970PFPURIwUQdck3x8UeYIiK0ALzj+qCIB2onsQ6OEA+JuAAjfpgs
	z/BquWD2v8KhEo+mMw11t6hXHiWhnpxAs+ItK/cZ6L81YPo7A7D/FNBVgzjIXDP1QegY0uxbOp52L
	4j7adhMw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xggoA-0000000Excl-3692;
	Thu, 24 Dec 2026 11:16:30 +0000
Received: from mail-dl1-x122c.google.com ([2607:f8b0:4864:20::122c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xggo8-0000000ExcQ-1HjX
	for linux-phy@lists.infradead.org;
	Thu, 24 Dec 2026 11:16:29 +0000
Received: by mail-dl1-x122c.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so1760554c88.0
        for <linux-phy@lists.infradead.org>; Thu, 24 Dec 2026 03:16:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798110987; x=1798715787; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7mjwopHKN30+t+hRndVoCXbvFPBA0EZaMjMkD0iqQ6M=;
        b=rJNuVahyv+bAp/+Dw/sUm9/E44OUtIinhHzkl+EDiXFx6nbOJ90eUT5POwuU1zI9FS
         w66gNSML8NBHlKLXn1meEL/lqyzj/1wXao9TU2rW3YGQAxVR/F6cic5S1y/NhNLXMk0G
         2OpiTT7kzWWCtyvsaFQd450S9fR910dLpOUdzDo7J+uQoeXu5qUqpcCEE+s6C0VmfRen
         JLKRMc6e4dxT6TAc38apzTTieoO3iPynk1AOqhovtZPJ5oHS2u1GXUEkDjb1Z0V8IVk0
         YxdNJIR4T8cdQFgLCZozOkSL60dLXTsrvOwh2rQvRzO+h/+b6Ux9DBkUBzpZWrtfwkHh
         XMew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798110987; x=1798715787;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7mjwopHKN30+t+hRndVoCXbvFPBA0EZaMjMkD0iqQ6M=;
        b=lDtFvMCUUThkm9Vb/n3pMCs1QsmSVC1zBewKhFSlJhPZAyOZORSKZQy6OlzOv4mAz2
         jcpCJR5UBBZNeqDjpZsvvinFP9IX256hjdwhX5XV2CkojCpVQ1evOLVK9809nB8RGDj9
         bnO59y4Y58J0vqkEqkWfssaK2hwbCv+Qkcs1DMhEUf4GrDzHgv+CYiAD+XUNCMIRa9YL
         HE5r01xmoLJYyXpzRyaUw2HOn5xzL/eNyRVIX6vdY5Px7ZEI5s4F5jk6T0/jngmUkVKe
         y8l1ejnjCP9ieUD1C6k9Om02m8C2KUQZs5JaFq/FDkrln/GgyC+sc7sTVnXJWaqWeMNt
         JXPQ==
X-Forwarded-Encrypted: i=1; AL+hErHNR4k9nlaIGzQsOVZne7x+wK2dANGXOuoshCb7rK4OG33qprwOcevsQDu2vQ2cRwwugVZcK/xkn3Q=@lists.infradead.org
X-Gm-Message-State: AB4q+uF50+HzRFo+/1/91r+vgQZaUYO1sIyHFc+m2wm6XJXjlQJx2YH5
	Rk4E/pyLkzflyL0cREJr1WKQ42bvZhSJYBco+zP5QnSkCD9VMpQxxFa9
X-Gm-Gg: AZFdTZeH+rOWriCKW08A4Qw+vdy5rX8UowFvo+UUpTmH5nfEq45GJz7YaFg2jfWkBSg
	Dy/mwJUscZ41v9PXgxiBOzSImeza6QgW71AF8w0CCw2DXqf0A15eYl7pp6hbBf9l1c350kZQQvd
	6m5Y8CU/apsxrfqB7MjftZ5wWdpvMjhswawVXfzBrvz/2eOEy/s72paEjNj10eE2zX1sbyS6dGZ
	mmtlCLJ0AD0irZycYNExJZqCc6GM0QQS2xUZSc44SReo+2+p08BSOE9xWsqi8fLAJZlG5fN1aCV
	J1qj8iE+EoTE3bXnuN72MI54VX34iuw4G47qoaV1nNXvfYCXUqERrPnr1KJ0kWi4S9LSJvwDkx8
	+a7ctOfYeEKQ1NroEIdkuPXo1sd4o1lkbqs53TcYXVq7Q/b+p+n+u/2AkkHFUJ8yNRfaKlybQYR
	owV4wc00dd2PU/jFE9VpbvEh1cUqw5bQOIJ7VnOGK6VdSmGcsk1W3tNc0QaQHul1j8C0wO0tPht
	HNu1yu6FKW9sXhA7xZmcI4rLNLfmo03eSO/4EswfT/0OpgXAufKAGS0LvUScxSY7TGC85XESxqi
	T/p/Ofa3LGJ8HNw1YItZdvu8DwTSyjiI6fIQUyt+9Z+U9lqjD0dJKPnvG5ORHF2GvVU=
X-Received: by 2002:a05:701a:cc5c:10b0:1b5:8f22:9803 with SMTP id a92af1059eb24-1c9b3734a21mr7284365c88.1.1798110986853;
        Thu, 24 Dec 2026 03:16:26 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm49258949c88.1.2026.12.24.03.16.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 03:16:26 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Tony Lindgren <tony@atomide.com>,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3] phy: mapphone-mdm6600: cancel delayed work on probe error
Date: Thu, 24 Dec 2026 18:16:20 +0700
Message-Id: <20261224111620.1070850-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_031628_371662_B741DA8C 
X-CRM114-Status: GOOD (  12.65  )
X-Spam-Score: -1.9 (-)
X-BeenThere: linux-phy@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux Phy Mailing list <linux-phy.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-phy/>
List-Post: <mailto:linux-phy@lists.infradead.org>
List-Help: <mailto:linux-phy-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/linux-phy>,
 <mailto:linux-phy-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

phy_mdm6600_probe() queues bootup_work before it can fail, and the
status IRQs and runtime resume queue status_work and modem_wake_work.
If a later step fails, nothing cancels them, and they can run after
ddata or the GPIO descriptor arrays are freed.

Register the three works with devm_delayed_work_autocancel() after
phy_mdm6600_init_lines() and before phy_mdm6600_init_irq(), so devres
frees the IRQs first, cancels the works second, and releases the GPIOs
last.

In the probe error path, disable runtime PM and cancel modem_wake_work
and bootup_work before phy_mdm6600_device_power_off(). Otherwise both
works can race with powering off the modem, and bootup_work can still
register the wake IRQ via devm_request_threaded_irq() after
devres_release_all() has started draining devres.

Fixes: 2ad2af081622 ("phy: mapphone-mdm6600: Improve phy related runtime PM calls")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
Changes in v3:
- Move devm_delayed_work_autocancel() after phy_mdm6600_init_lines() and
  before phy_mdm6600_init_irq() so devres cancels the works before freeing
  the GPIO descriptor arrays (Sashiko / Manivannan Sadhasivam).
- Disable runtime PM and cancel modem_wake_work and bootup_work before
  phy_mdm6600_device_power_off() in the probe error path to avoid racing
  with power-off and registering the wake IRQ while devres is draining
  (Sashiko / Manivannan Sadhasivam).
- Link to v2: https://lore.kernel.org/r/20261201041928.3163542-1-congnt264@gmail.com

Changes in v2:
- Use devm_delayed_work_autocancel() instead of cancelling by hand in the
  probe error path. The devm IRQs can still queue status_work after a
  manual cancel (Sashiko review of v1).

 drivers/phy/motorola/phy-mapphone-mdm6600.c | 24 ++++++++++++++++-----
 1 file changed, 19 insertions(+), 5 deletions(-)

diff --git a/drivers/phy/motorola/phy-mapphone-mdm6600.c b/drivers/phy/motorola/phy-mapphone-mdm6600.c
index ff364a990187..33e90324f8b8 100644
--- a/drivers/phy/motorola/phy-mapphone-mdm6600.c
+++ b/drivers/phy/motorola/phy-mapphone-mdm6600.c
@@ -5,6 +5,7 @@
  */
 
 #include <linux/delay.h>
+#include <linux/devm-helpers.h>
 #include <linux/err.h>
 #include <linux/io.h>
 #include <linux/interrupt.h>
@@ -561,10 +562,6 @@ static int phy_mdm6600_probe(struct platform_device *pdev)
 	if (!ddata)
 		return -ENOMEM;
 
-	INIT_DELAYED_WORK(&ddata->bootup_work,
-			  phy_mdm6600_deferred_power_on);
-	INIT_DELAYED_WORK(&ddata->status_work, phy_mdm6600_status);
-	INIT_DELAYED_WORK(&ddata->modem_wake_work, phy_mdm6600_modem_wake);
 	init_completion(&ddata->ack);
 
 	ddata->dev = &pdev->dev;
@@ -574,6 +571,21 @@ static int phy_mdm6600_probe(struct platform_device *pdev)
 	if (error)
 		return error;
 
+	error = devm_delayed_work_autocancel(&pdev->dev, &ddata->bootup_work,
+					     phy_mdm6600_deferred_power_on);
+	if (error)
+		return error;
+
+	error = devm_delayed_work_autocancel(&pdev->dev, &ddata->status_work,
+					     phy_mdm6600_status);
+	if (error)
+		return error;
+
+	error = devm_delayed_work_autocancel(&pdev->dev, &ddata->modem_wake_work,
+					     phy_mdm6600_modem_wake);
+	if (error)
+		return error;
+
 	phy_mdm6600_init_irq(ddata);
 	schedule_delayed_work(&ddata->bootup_work, 0);
 
@@ -621,9 +633,11 @@ static int phy_mdm6600_probe(struct platform_device *pdev)
 
 cleanup:
 	if (error < 0) {
-		phy_mdm6600_device_power_off(ddata);
 		pm_runtime_disable(ddata->dev);
 		pm_runtime_dont_use_autosuspend(ddata->dev);
+		cancel_delayed_work_sync(&ddata->modem_wake_work);
+		cancel_delayed_work_sync(&ddata->bootup_work);
+		phy_mdm6600_device_power_off(ddata);
 	}
 
 	return error;
-- 
2.25.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy

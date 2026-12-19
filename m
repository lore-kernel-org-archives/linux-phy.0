Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EA3F606A32D
	for <linux-phy@archiver.kernel.org>; Sat, 19 Dec 2026 06:22:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sPry4StG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=moiav+N4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	References:Mime-Version:In-Reply-To:Date:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=BZ44+LnCDsJXhOzxrCHdoNJoeVegz38yWg4nkcVqxU4=; b=sPry4StGPkZGVfkgqMUtrqA9Yr
	tXhIVrUZ9xzcpsQAy4pAO1YoIVHpzZ7SxZz+dPNnm//p2hxVUvQ2ui7lYV/q9IfiKCqqK3Yos5of3
	7UHRqZ3nhE1E9gMs8Gd910U0n9d6smQjStrvPcnfreqdM6//Yvm3QyiwJIdJNfMbpfsx6XzJyyzND
	U8UeV52aOLt4AInTq3QxEPvMpa7wzQAQG/Y05Qj8MYLxVxugpNYAF0f+7sLVQRl7pxd7/KzcZMWv4
	tqpVdQjT5LVXPqe8HxfZOEWJtnT2z73IpYcT3q8Ax0xwRAHqR6Y9QCwrsIfiZxbTa2n9VByvw4xyR
	jZt/rrAA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xenpX-00000004CdT-1Xmc;
	Sat, 19 Dec 2026 06:22:07 +0000
Received: from mail-pj1-x1048.google.com ([2607:f8b0:4864:20::1048])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xenow-00000004CR5-2aRl
	for linux-phy@lists.infradead.org;
	Sat, 19 Dec 2026 06:21:36 +0000
Received: by mail-pj1-x1048.google.com with SMTP id 98e67ed59e1d1-3b4092b645aso2480725a91.2
        for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 22:21:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797661289; x=1798266089; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nrjzmQ7DDHOam+I7aJ/oyikdsupTrHiY8Fbw+2HKl7M=;
        b=moiav+N4rp8omh/Z5T4JWGuiJN6AXbxgCj732/3lQDCwHie2gFZBqO5qlvgpAqMWuJ
         gsYU8tM7kUi7z4QI+snFYw9eDyT/rFA8lH2BzRUOz6nWOLJq6bDpyBWgcgxSXR63Dhix
         l/H3sKtzJCK6dPGzcpwdx/n0SzQf0TqWlP6LMR1MvmFOLq1YphzOMqfuXDYf6pncV1aE
         iSLk6Enfdnc2nbrSUWR2eG+ROnEUa9xUcpuGQy3KQfpcX3pk5Soh16S959HxUFqfZTds
         ccOPzroxE4IQ6l+ebeZOz/QzRoYGYRNqVs84qKfofrnzacgaB5JeS6FjpucYthGgtomH
         mdJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797661289; x=1798266089;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nrjzmQ7DDHOam+I7aJ/oyikdsupTrHiY8Fbw+2HKl7M=;
        b=Vlq5w+VdW/TlEZb4MXFGT38a1loIXJKAYvzQ8GCwf59Qk0pQLPUB8bNMEuxhDtJxIp
         qd7t4Q6yEZlteRRCt9qdneE0LYZCfjZ+tbbMS8TAizltG1fBilOX1c7zzkB3sJUVK7Vh
         py+URnEUaRZHea7INPysD6WGf/kGePQOVqkA9qAbYFvQBELQilP7QLGA5kBKsRMb9a84
         k0lhciXuHzyAh5hM1rKS9D6m5fs3LEmMJk7E+2ghNlhkCao0BLNNVzhLjrTY0NVkzoTp
         IKN+FXGPvVClKFe2whdiR7hW/R8tpF7rGxvcjVd1GcDrai7IkY4Yc+dgo5CPGyYvnmUc
         +BoA==
X-Forwarded-Encrypted: i=1; AL+hErHsMUhhbYJp7EctjqYoAVc7h256DFtlJ/aJVdINpM9uC/tevuK8FiFpM4/hUu4oFGcVN2Fz5A/NP2w=@lists.infradead.org
X-Gm-Message-State: AB4q+uE1fHuZgQpJjB2SCooNsq5knWjHtCWu2m2nuphCLYcmhuY1V/ul
	UPkDiqRAOOQVH4W+QyFMwq8JnJ1vv97TOwmyT0K0pLKT2NSCSY42FvhdwH9AHQDQLv5kvVej1CK
	J27iWwMtQgjWyGQ46Xg==
X-Received: from pjqz5.prod.google.com ([2002:a17:90a:b105:b0:3b8:1f3f:8e02])
 (user=rdbabiera job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:4d86:b0:3a0:7261:d58e with SMTP id 98e67ed59e1d1-3b9b68ffec9mr662898a91.22.1797661288774;
 Fri, 18 Dec 2026 22:21:28 -0800 (PST)
Date: Sat, 19 Dec 2026 06:21:19 +0000
In-Reply-To: <20261219062115.3928958-9-rdbabiera@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261219062115.3928958-9-rdbabiera@google.com>
X-Developer-Key: i=rdbabiera@google.com; a=openpgp; fpr=0B74D21BCA57BD40083A73A0DB00FC8CD80B20A1
X-Developer-Signature: v=1; a=openpgp-sha256; l=1684; i=rdbabiera@google.com;
 h=from:subject; bh=Fe1jALnSYsj9J1GgsQr6wMpgTcXi5eigUsxMRCFtkxA=;
 b=owGbwMvMwCV2m+FPzw1uhYWMp9WSGLLVlGJifgrZLDlZVVHYt1KETcTu8Ae7i8EBjKwC/p+WS
 25581e+o5SFQYyLQVZMkYW75JL0qfC9DhxWxQtg5rAygQxh4OIUgIlM9GFkeFN3M+Vryb4+TUmT
 IKEn0p3/dQ73Pn5We+zdGtcj/yf6H2VkeO4VLHvN3cPj3SUmsaL9oVdf7N/QxLRv8kdD6aob232 esQMA
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261219062115.3928958-12-rdbabiera@google.com>
Subject: [PATCH 3/7] usb: dwc3: host: Forward the xhci reset hooks to the glue
From: RD Babiera <rdbabiera@google.com>
To: gregkh@linuxfoundation.org, Thinh.Nguyen@synopsys.com, 
	mathias.nyman@intel.com, vkoul@kernel.org, peter.griffin@linaro.org
Cc: andre.draszik@linaro.org, tudor.ambarus@linaro.org, 
	neil.armstrong@linaro.org, mani@kernel.org, badhri@google.com, 
	linux-usb@vger.kernel.org, linux-phy@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, RD Babiera <rdbabiera@google.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_222131_716095_7C2EE403 
X-CRM114-Status: UNSURE (   8.02  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Thinh Nguyen <Thinh.Nguyen@synopsys.com>

In host mode, xhci resets the controller through USBCMD.HCRST instead
of DCTL.CSFTRST. Forward the xhci-plat reset hooks to the glue soft
reset ops, so the glue sees the same sequence in both modes.

The glue ops run under xhci->lock here. If they take dwc->lock, it
nests inside xhci->lock.

Signed-off-by: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Signed-off-by: RD Babiera <rdbabiera@google.com>
---
 drivers/usb/dwc3/host.c | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/drivers/usb/dwc3/host.c b/drivers/usb/dwc3/host.c
index 8c38b1119198..4c8aad3c8304 100644
--- a/drivers/usb/dwc3/host.c
+++ b/drivers/usb/dwc3/host.c
@@ -86,9 +86,32 @@ static int dwc3_xhci_resume_quirk(struct usb_hcd *hcd)
 	return 0;
 }
 
+static struct dwc3 *dwc3_xhci_plat_to_dwc(struct usb_hcd *hcd)
+{
+	return dev_get_drvdata(hcd->self.controller->parent);
+}
+
+static void dwc3_xhci_plat_reset_prepare(struct usb_hcd *hcd)
+{
+	dwc3_soft_reset_prepare(dwc3_xhci_plat_to_dwc(hcd));
+}
+
+static void dwc3_xhci_plat_reset_asserted(struct usb_hcd *hcd)
+{
+	dwc3_soft_reset_asserted(dwc3_xhci_plat_to_dwc(hcd));
+}
+
+static void dwc3_xhci_plat_reset_done(struct usb_hcd *hcd)
+{
+	dwc3_soft_reset_done(dwc3_xhci_plat_to_dwc(hcd));
+}
+
 static const struct xhci_plat_priv dwc3_xhci_plat_quirk = {
 	.resume_quirk = dwc3_xhci_resume_quirk,
 	.plat_start = dwc3_xhci_plat_start,
+	.reset_prepare = dwc3_xhci_plat_reset_prepare,
+	.reset_asserted = dwc3_xhci_plat_reset_asserted,
+	.reset_done = dwc3_xhci_plat_reset_done,
 };
 
 static void dwc3_host_fill_xhci_irq_res(struct dwc3 *dwc,
-- 
2.98.0.rc1.299.g237ac43ce3-goog


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy

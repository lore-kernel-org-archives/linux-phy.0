Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49EA6606A32D
	for <linux-phy@archiver.kernel.org>; Sat, 19 Dec 2026 06:22:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QHNJAey2;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Bx3w7hSO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	Mime-Version:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	References:List-Unsubscribe-Post:List-Owner;
	bh=FY649BuFNfvILmeJ5UjQjJOoSPxLOh17RD1QovoNIUE=; b=QHNJAey2tBkYWRPgf29Zt18KCj
	6ULoeQSm0/lMhtqqPjn34A8JaG0Wrt7MthgMzkkNB7GOY/y5XR7Jr9J6B9kkoyoZpDib0duchJJA9
	spn87btc59JRcbEq6isdOSSJnrMm+zcozYZMHoAUPfKiuRdrbyf5RTjXnXoJ5vEETAlHoZ4f8zkl6
	CitmvttS06JPSEPdaPwlvwXVOlrnJNN8wsKlXkWnA9GFYCH4EWyYh9TxrxNuCzut7qBQ46ttE/QRu
	GHo2e++dAYEzgYXFhOqmDuwHLpwygLSJUUxa5xW4nr8gnQdBTetcYvM2FBkqAhF7fSF9GFm0Ptx5b
	nMypYBDQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xenpi-00000004Cgs-3TXl;
	Sat, 19 Dec 2026 06:22:18 +0000
Received: from mail-pl1-x646.google.com ([2607:f8b0:4864:20::646])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xenov-00000004CQq-3GWy
	for linux-phy@lists.infradead.org;
	Sat, 19 Dec 2026 06:21:37 +0000
Received: by mail-pl1-x646.google.com with SMTP id d9443c01a7336-2f0578f1d51so42410415ad.3
        for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 22:21:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797661285; x=1798266085; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nddoAaDRiFfxTeh+GQ8yhYRc6g9MyQVBsFu1HPjBIt4=;
        b=Bx3w7hSOM00oFnzOy8Zu1bo/QTDJ+Vpl/AtLaW0RF3PCX3rYUxha9W7vEzjQhpVcVc
         32CsYfgueNbMfs+qB6dxn90/MWQ8K0FPVvzQIMJDpX16qq+oElfj7EF+ySsM1Kfj/Per
         PmWoIMKeFUwCKFm9OUpduaqCaJyz8MZxlSwjc2fgaaATkgPJ7hcc6v8sQf+8fV8zL+/i
         Pa9s7QkHFY2MzkPdT8NLQYKyRsayRuI/MXrniKU73QJaIX7rWof51a0QKXIl3qN+debl
         KMMKCyG0z3lM6eq8aDwEa6dsjy7uBgTG4q3T7DBYNHbb5UH9xigfRVCBdrIItbyZZE30
         ujrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797661285; x=1798266085;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nddoAaDRiFfxTeh+GQ8yhYRc6g9MyQVBsFu1HPjBIt4=;
        b=UOEDUXKJecm/kRwqbBVZd3d6GLHr5MKBfj/3+jCj33pQ7vmcp43m4q0orjECmQrzwB
         B/Eo25ZXuB59c/xaVRluWlzl5qVVn3LwbfFj6AS24zn7Bbie3yCdGVXfg3PRmrGtpzCH
         D3BlLeucv3lcEfmOD38gFQaSYOUuc+j5jHgbHzIi8Py77D13rhxyxMUR+5Tahat8dIhH
         bC/vWAZy2O/rRTewvYQcfGXBRDwkJoA+H9qeFUDtwrOHsp0szedEObvM4yAgDMlpwW7p
         XdmXAvRsJgX85CAQnCwXNuweabZdXYeIIVuRHVBZH3jPDc2Z6rd5NGgL/hw9+4qaxjqx
         8cYA==
X-Forwarded-Encrypted: i=1; AL+hErH4geIYg4UmYy2+No6K35UwUYI5fHz0NLnMm557wqD80PW7oHDNM5PhE0NPr98KsElduHnUaAk/wDk=@lists.infradead.org
X-Gm-Message-State: AB4q+uHSCcklOgwzvksG+p2PWabDiJrAyhHHEtZZ3FP39p5QBMaZqnfW
	jJX+k6JWbD0NZg2k8EJSAGzHEEfKvQm2tQjNabOc551W2cCyOjq6VD8sqLT1rPw7Oi5SUGkLVrp
	GzjntI8FR8hlCn5z5iw==
X-Received: from plfu10.prod.google.com ([2002:a17:902:e5ca:b0:2f5:963e:e977])
 (user=rdbabiera job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:d503:b0:2f1:95c8:a723 with SMTP id d9443c01a7336-2f590d8ad89mr6495715ad.38.1797661285056;
 Fri, 18 Dec 2026 22:21:25 -0800 (PST)
Date: Sat, 19 Dec 2026 06:21:16 +0000
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-Developer-Key: i=rdbabiera@google.com; a=openpgp; fpr=0B74D21BCA57BD40083A73A0DB00FC8CD80B20A1
X-Developer-Signature: v=1; a=openpgp-sha256; l=3241; i=rdbabiera@google.com;
 h=from:subject; bh=tHljeCPNMmHb+X62L3WYtjSGqVHBj6c4sOMb3FAt/3A=;
 b=owGbwMvMwCV2m+FPzw1uhYWMp9WSGLLVlKKXmEzc+vfmIkemslXzfEyipt+SuKJyUn4BWyOnX
 MZcs/THHaUsDGJcDLJiiizcJZekT4XvdeCwKl4AM4eVCWQIAxenAExE6D8jw7SJi+RE7fcu+u+R
 UNTwd9kh9+Upc3Xia141+s5g47ljkMfwP0FK7HHpQ5tff9rcM0JFj5me99yh8Fl+T+2S/ZNFqj/ 1cQMA
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261219062115.3928958-9-rdbabiera@google.com>
Subject: [PATCH 0/7] usb: dwc3: Synopsys STAR 6887553 soft reset workaround
 for Google Tensor
From: RD Babiera <rdbabiera@google.com>
To: gregkh@linuxfoundation.org, Thinh.Nguyen@synopsys.com, 
	mathias.nyman@intel.com, vkoul@kernel.org, peter.griffin@linaro.org
Cc: andre.draszik@linaro.org, tudor.ambarus@linaro.org, 
	neil.armstrong@linaro.org, mani@kernel.org, badhri@google.com, 
	linux-usb@vger.kernel.org, linux-phy@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, RD Babiera <rdbabiera@google.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_222131_727376_2D4A9FD6 
X-CRM114-Status: UNSURE (   9.59  )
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Synopsys STAR 6887553 ("Potential Type-C and PIPE Interface misbehavior
during Soft-Reset assertion") affects DWC_usb31 2.10a and earlier. A
core soft reset (DCTL.CSFTRST or USBCMD.HCRST) is asserted
asynchronously to the controller's pipe_pclk domain and can corrupt the
DisRxDetU3RxDet_ack output, causing it to assert toward the ComboPHY's
Type-C Assist (TCA) block while the PIPE power state is still P2 rather
than P3 or lower. This causes TCA mode switch failures.

To work around this, the ComboPHY MPLLA is forced off to stop pipe_pclk
before soft reset assertion, and released after assertion and the
controller's internal handshake. The controller also prevents USB3 PHY
suspend, and the TCA ss_rxdet_disable signal is overridden to 0 to mask
Type-C requests until reset completion.

These steps must be interleaved between the controller's own reset
writes, motivating the following requirements for the dwc3 glue:
- Hooks around USBCMD.HCRST in xhci_reset() and matching soft_reset_*
  ops around DCTL.CSFTRST in dwc3_core_soft_reset()
- API exports from the Google Tensor USB3 PHY helpers to override the
  MPLLA and ss_rxdet_disable signal

Merge strategies:
Patch 6 and Patch 7 should land in the same release, since Patch 6
enables the ss_rxdet_disable override in google_usb3_phy_init() that
Patch 7 releases.
1. The series is carried through usb-next, with Mathias's ACK on Patch 1
   and Vinod's ACK on Patch 6.
2. Vinod provides an immutable branch with Patch 6, and USB merges that
   branch to apply Patch 7 (with Mathias's ACK on Patch 1).

Testing done on Google Tensor hardware. Validated 800+ TCA transitions,
including power-on reset to no connect (PoR->NC) as well as no connect
to USB (NC->USB). The soft reset sequence was verified in both host and
device modes.

RD Babiera (2):
  phy: google: Add USB3 API for the STAR 6887553 DWC3 soft reset
    workaround
  usb: dwc3: google: Add STAR 6887553 soft reset workaround

Thinh Nguyen (5):
  usb: xhci: Add platform hooks around the host controller reset
  usb: dwc3: Add glue hooks around the core soft reset
  usb: dwc3: host: Forward the xhci reset hooks to the glue
  usb: dwc3: Split out and export dwc3_enable_usb3_susphy()
  usb: dwc3: gadget: Serialize SUSPHY in exit against the soft connect

 MAINTAINERS                        |   1 +
 drivers/phy/phy-google-usb.c       | 146 +++++++++++++++++++++++++++++
 drivers/usb/dwc3/Kconfig           |   1 +
 drivers/usb/dwc3/core.c            |  40 ++++++--
 drivers/usb/dwc3/core.h            |  28 ++++++
 drivers/usb/dwc3/dwc3-google.c     |  64 +++++++++++++
 drivers/usb/dwc3/gadget.c          |   5 +
 drivers/usb/dwc3/glue.h            |  10 ++
 drivers/usb/dwc3/host.c            |  23 +++++
 drivers/usb/host/xhci-plat.c       |  32 +++++++
 drivers/usb/host/xhci-plat.h       |   3 +
 drivers/usb/host/xhci.c            |   5 +
 drivers/usb/host/xhci.h            |  34 +++++++
 include/linux/phy/phy-google-usb.h |  38 ++++++++
 14 files changed, 424 insertions(+), 6 deletions(-)
 create mode 100644 include/linux/phy/phy-google-usb.h


base-commit: e6fe05cfad675ef3c025519e6e5981f7273c6afe
-- 
2.98.0.rc1.299.g237ac43ce3-goog


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy

Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03888606A32C
	for <linux-phy@archiver.kernel.org>; Tue,  1 Dec 2026 01:30:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=32RDOX0f;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=ezNoEeWQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Subject:Cc:To:Message-ID:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=k8xUE9zlJwOkNibF42CSoAHoDySplW2hyaY68tOnM+w=; b=32RDOX0fUOoQMuqS4mVbpalxSt
	TeQDPmMrECjcRoXtPg5JODusSuaAkjHbQldVKir4QdzrscyxEzJJGs8tsm8SmqCebWGUnNO+cqWU+
	qC8LP78j5XXn7oZkxmneXAIrF4qIx8DwICV/sf4/WmD31einu1qd/uQLVnVg+SPH27Lv/NTjOVTr/
	rnhAXMk4k8PrK8ZKj4kU1O0XZkL5AYeCWwCh/NVr8UUkzBBsm7KX5CzoVuC3fzcN9V0xFAwT+VN3e
	qOYKjhlQCbRnaPOPYuVkJSEkTqmEt+nddcHWOvbnNyWWPWZFcpT9Fg8raO4MhcJUsCz2JgvVIqWFg
	3zUV227A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYChb-00000006BRs-34tW;
	Tue, 01 Dec 2026 01:30:39 +0000
Received: from cmccmta8.chinamobile.com ([111.22.67.151])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYChX-00000006BRH-1YxV
	for linux-phy@lists.infradead.org;
	Tue, 01 Dec 2026 01:30:38 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=ezNoEeWQkdeC/TYSTenW0T9S0TPr8W4DB5sKqNOVAqAo3uGbtUGi8qEe5VGaNQRLl2G6bg6U/AXnU
	 EbrIKfcE2JjU+aO9Sflnn/f8BjY6HAmeO7o+YlQtg6hAr6xRX9Ag0JNLjn+jtfcxygnSiUjGQHUR6N
	 p3jaPx1tpC2vUc6I=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG: 00000000
Received: from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app06-12006 (RichMail) with SMTP id 2ee66b0e2331d07-4c5a4;
	Tue, 01 Dec 2026 09:30:25 +0800 (CST)
X-RM-TRANSID: 2ee66b0e2331d07-4c5a4
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG: 00000000
Received: from [198.18.0.31] (unknown[223.108.79.103])
	by rmsmtp-syy-appsvr07-12007 (RichMail) with SMTP id 2ee76b0e233061b-08d43;
	Tue, 01 Dec 2026 09:30:25 +0800 (CST)
X-RM-TRANSID: 2ee76b0e233061b-08d43
From: Xia Yan <yanxia@cmss.chinamobile.com>
Date: Tue, 01 Dec 2026 09:29:58 +0800
Message-ID: <179608859851.20706.4670687392642504600.hisi-inno-v2-review@cmss.chinamobile.com>
To: Manivannan Sadhasivam <mani@kernel.org>
Cc: vkoul@kernel.org, linux-phy@lists.infradead.org, neil.armstrong@linaro.org,
 p.zabel@pengutronix.de, lpc.li@hisilicon.com, xuejiancheng@hisilicon.com,
 shawn.guo@linaro.org, shawnguo@kernel.org, kishon@kernel.org,
 linux-kernel@vger.kernel.org, yana06070@163.com
Subject: Re: [PATCH] phy: hisilicon: fix UTMI reset leaks in INNO USB2 PHY
In-Reply-To: <179578227492.13164.6236523920077624562.b4-reply@b4>
References: <20261111085942.159625-1-yanxia@cmss.chinamobile.com>
 <179578227492.13164.6236523920077624562.b4-reply@b4>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_173035_969539_B95D4A85 
X-CRM114-Status: UNSURE (   4.25  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.4 (--)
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
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mani,

> This is not a critical fix to backport. Please drop the tag.

Thanks for the review. I have dropped the stable Cc in v2 and added
your Reviewed-by. I also wrapped the devm_add_action_or_reset() call
to address the 80-column checkpatch warning.

v2: https://patchwork.kernel.org/project/linux-phy/patch/20261201011859.16873-1-yanxia@cmss.chinamobile.com/

Best regards,
Xia Yan



-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy

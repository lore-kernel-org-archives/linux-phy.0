Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49DFD606A321
	for <linux-phy@archiver.kernel.org>; Wed, 16 Dec 2026 15:47:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SaBWmj8S
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZnnSvcP38LMI0rDI1lnDf4ectxkVNLrBdZS82ZKeC4Q=; b=SaBWmj8SzTN30aWyTmsl/u5hHd
	4ZeKR0vIhqjOztNev8tortq91EBVdTo60sf7drlXWlAD9KFru++Myq5gqMXdlQcCDN0+sLViR3Ni0
	BCtbM8AfYG2SRdPbk5Gb5stWHShRR5ZKDrgFvXNJwjvTLCVUSpa5kGn0CRLb55tvOuJXPlN4Gc8WO
	wJuXyv44UskJqYX9SIkMXqT2fVFS54cJdpj0yp3pBIU0KJ++97HCvuDpzqMIsgdq44jmeFqk+foeq
	Um9PN+2PjkXNT8TxYqBu7a+NAVR0cwc5gZc5OhUZkIktU3AJ/bb0ORj6aARILO2B4XHVqjTGSpVEz
	0mcJZoWA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrDa-0000000EDlR-39Uk;
	Wed, 16 Dec 2026 15:47:02 +0000
Received: from mail-wr1-f50.google.com ([209.85.221.50])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdrDT-0000000EDja-1mCD
	for linux-phy@lists.infradead.org;
	Wed, 16 Dec 2026 15:46:57 +0000
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso123174f8f.1
        for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 07:46:54 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436013; x=1798040813;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3kpmRdCyNWXoR2A6Pix84bi2KzhlhIIvxYTtnD1WOsw=;
        b=NnYEAnNOpbSmqX6zyN90qxvyWNJmv6DR0314te1n7bIJK+dikO+OCNYz/r9FPRsHaT
         vivMMvrVTJ/JuVaFdvkc6j43sGbL/ux6WUe+Lr6RCb60PsAh/Omoy855v0vEEFVyUGEd
         AnitC2r6K7EqV0To1rmrKYvuUJHz24AX3/VNVedL1ih2almBsbRpo8SwISQM9vKbjPAH
         hAR31ueuT6LeBx8EMZy/W/lODLSIsq8FE170RxRrpnR9v6Ga35rtp5sJMV/2XQAVm8KA
         N/NSB2vhA2LKroQG5LQtHdte5aI2Y8L1USIDi44ePV/9rGqMuf0geV+Inb33FPhzs6BO
         oSpQ==
X-Forwarded-Encrypted: i=1; AL+hErEBoQKnnHT3Ps4OR+Z50Ti8gx3THaELdg214b8ZZR4+rODfrINWgzDGfDZgNHp9O8QkV2yaGPYNBns=@lists.infradead.org
X-Gm-Message-State: AB4q+uH1Lsnku1xtaH2iNgZKvg25HDiAaBXhG99PgEywR8O2/SWDmDZx
	MUjgt5W4EcNVMh7ei9SFAj+jD+YHbo3yjpQT56Qtl2IiQH1F/71NW8Ph
X-Gm-Gg: AZFdTZcmFxbGWRgQdAz439KsnVhzEG4ImiI9Pz1KVtxSdXJooFLSt7f1jmaTAtcdia3
	i45tUEYYBZdDi6CRV4l+91DfbAId97OPVQydXyx4qcnZ3kHVLOjJbnNfCBfT8gSqQfWsIIS7qRP
	LnmUe2uT2elj+Ym9rnU7qjIT0DyMKIQ4q/so/P+ar/ncv07fxu0v9VbV07hsg5m5TyFjyShrqgP
	Z6OC1L+U8B9oOSe1MyNHUOMCnpTFFdBuTAw+LieOzqdOBg5vQdVdibQVqx8Je0jrxnktLJ/2LR8
	CoRhto8b5EWlhj4BzkR8yntivToiMzvct1mB7ymkgX+QFtNPfw5UnufDQsqnIdojQdFHCxX3wDi
	QnWSL2iwmuVfOAAqZghSmXVcd9NnEd30QIi64/TEbj9BiMRA3yY9D184B+qPrZ6LZ05uNX32SXf
	KLdMnWBCG/0s2OzRCocCVzgBKxONPeXe24fRjxrLtr+DRhbZ5o1gOaA1MCQ99deM5Y0wUQPBeOV
	mtbvcbHqCTjiDbddLmYHVDjKAd0XcN39hDulTQDRExohLCuyU4p7GPqSi81OChZX+iia+GC610V
	XABsBT2vm7UpLskOd+O3l1LTCcLe3jpaxj6W0IZzDh5WY0uEP7mdzwdRLC2RwH/ayykxCiQnpbU
	47SuhWIaIxtS63oEKF8rNsZLadxFBjJLIWE4X1yaGYqQiAA==
X-Received: by 2002:a05:6000:2709:b0:4a7:a8f:5297 with SMTP id ffacd0b85a97d-4eb8483ec17mr766742f8f.19.1797436013376;
        Wed, 16 Dec 2026 07:46:53 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c76csm6251570f8f.28.2026.12.16.07.46.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:46:52 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Lee Jones <lee@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Jianxin Pan <jianxin.pan@amlogic.com>,
	Ronald Claveau <linux-kernel-dev@aliel.fr>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	mfd@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: Re: [RFC PATCH 00/22] Amlogic T7: display (VPU and HDMI TX) and Mali GPU
Date: Wed, 16 Dec 2026 15:46:50 +0000
Message-ID: <20261216154650.1406363-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <3ed07d9e-b424-4cd8-ab21-1bfcce408b88@linaro.org>
References: <20261213100421.907799-1-tanure@linux.com> <3ed07d9e-b424-4cd8-ab21-1bfcce408b88@linaro.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_074655_475509_44121C04 
X-CRM114-Status: GOOD (  16.23  )
X-Spam-Score: -1.0 (-)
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
X-Spam-Status: No, score=-8.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Neil,

On 12/14/26 09:51, Neil Armstrong wrote:
> It would be better to reuse the current drm/meson by making it more
> modular, try to move the current GX/G12 code into callbacks and implement
> the T7 with this.

OK, I will do that. I compared the registers: of the 81 VPU registers in
the T7 driver that meson_registers.h also defines, 79 have the same
address as on G12A. Only the two OSD scaler control registers moved. So
most of the T7 VPU code is already in drm/meson, and the T7 part becomes
small: the encoder routing through the secure monitor, the per-OSD
colour matrix, the OSD blend and scaler setup, and the video clocks
through CCF.

My plan:
1. A refactor with no functional change: a per-SoC ops structure in the
   match data replaces the meson_vpu_is_compatible() checks in the
   plane, CRTC, VIU, VPP and HDMI encoder code. I can test G12 on a VIM3
   (G12B). I have no GX board, so I would need help to test GXBB, GXL
   and GXM.
2. T7 VPU support as one more set of callbacks.

I would base this on Ronald's CCF series, because it also changes
meson_drv.c, meson_vclk.c and the VPU binding. Is that fine with you, or
should I wait until it is merged?

> Separate nodes, as today for GX/G12.

OK. The T7 HDMI transmitter becomes its own node and a drm_bridge driver
(DRM_BRIDGE_OP_HDMI), linked to VPU port 1 and to an hdmi-connector
node. The HDMI PLL and video clock setup stays on the VPU side, as
meson_encoder_hdmi does today.

Other changes for the next version:
- The T7 HDMI TX PHY has its own register block in the analog control
  area, accessed by MMIO, so I would keep it as a separate PHY driver.
  If you and Martin prefer it inside phy-meson-hdmi-tx.c once Ronald's
  series lands, I can move it there.
- The clock patches (HDMI PLL fix, video, VPU and HDMI TX clocks) go to
  their own series. My vid-pll-div patch does the same as Ronald's
  03/18, so I drop it and use his.
- The cursor plane comes later, as a separate patch.

Thanks,
Lucas

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy

Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58D59606A322
	for <linux-phy@archiver.kernel.org>; Wed,  2 Dec 2026 13:07:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pOcV2C0K;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oe2iNJ/b
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0wf/u1Ez/HONAic7LaokuL3mq8wIpLaOPoF4wX95V8U=; b=pOcV2C0KuG/ryV9ROpHqu9v8Ip
	mK7vamMd5CkRCrcH4rb1k24XtGRYmWZSozq3EOB+aIuaxjf6P+7V3I7xKBxcKHvXnPhxHFtMvjwaC
	zvsaRgvaLaj/k5kz7bZg0ezGGKqyvnf0eA97yqsgCGI5kxqhCceu7o6tMJhIlaPsrV6bVvqpGVD2y
	POBY1Qt3dSSs7w3PXCHYZj38I2U+bvxfqdsMOR/u2UNSDFj1F9Cq2bqTr/L0u6x7cDEsJhTuIKHPp
	VtWlmZBGKmcokd5LvbUT6VUxX2YXHY4tbj/FhVIMUEX69nr7WHRYHcm0CX63BgTre+BsUtPyhuK8t
	1AOY7VyQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYk3P-0000000BYXa-3q3y;
	Wed, 02 Dec 2026 13:07:23 +0000
Received: from mail-pj2-x04.google.com ([2607:f8b0:4864:39::4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYk3O-0000000BYXF-0vMF
	for linux-phy@lists.infradead.org;
	Wed, 02 Dec 2026 13:07:23 +0000
Received: by mail-pj2-x04.google.com with SMTP id d9443c01a7336-2f138cc0a18so13380485ad.1
        for <linux-phy@lists.infradead.org>; Wed, 02 Dec 2026 05:07:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796216841; x=1796821641; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=77hpPK1KNPEHp/E0lxP7yx6ZMN7qc0T3E80eoykOMOE=;
        b=oe2iNJ/bE8+kfHxCRmR0Z6U4RWmhO1yYozA5OWlb0CYptJqz1MaUBNWahTQ1gP0x2x
         ofXxdvvxlFppyXydbiJSJ5ed6WLQpi0u/laB2F2P2RqU/+8fSNZIj9Hze6CXUfRmoah9
         LrEshxwLyy+qfqCPGiIvY8tkRfEiF3KKdjP5uYbmyXAlCFL09Bv9aAbZxSW/r7P6g4kI
         RNNPUZ0KSuN9lkIo9itCEbEy0uILREQTeqH2I8C0wCLNqFV/4Lqd1ZIOAacSeynq4UIZ
         w8/oDzzrlLHXia/5PTXqhKxijnqkKH/9ygJQk6J+0geLzOR7iHrRmRKbIM/2tCTcCdDf
         9dSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796216841; x=1796821641;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=77hpPK1KNPEHp/E0lxP7yx6ZMN7qc0T3E80eoykOMOE=;
        b=QVLsotQA8RwkmMJoxkKWF2XhSE94ARkI+4Wmzk8HlcxZBkONbdzupaiLLvxdl7XR2h
         Wm8vbJrfjyj9jKn6mu5zJLtB9Hwl3FWJl/OFGrD1EzyVRtoCekUqahfS3mvJ4ozjkaSB
         iLy6XrnK2UD9q3nbujM7nWKpSBHJnArMyMqXYs7Hy+kv2utgmHIPA2EBkbAPIKksMADf
         gD1z+fCfBcK160mvjfgobm5UKof8khmmPy5+r5bH0IMWfk8yLgH1qm3d0tp3SF1x7h+K
         apz7T3O+HUk85SoifimcKgzLGELOy0Zrytd7QRkIyYYr9mUVo/QNsYZX44vPlw+4lXNx
         XX2w==
X-Forwarded-Encrypted: i=1; AL+hErGMgPS+7775hwi62xvcUybVUxqTOe0YXD1lUHWw+YoSG+3gKMpu2jagn5Ugso6k2SDmPrAq6S/l7GE=@lists.infradead.org
X-Gm-Message-State: APuU4Z//grOey95tMOFLfu7JgIKJLgFONI6lr3gVyNnjL1m++qh5FmAN
	n+fAOcnkx8RWArl4WWXPnVv60DV8Uqmu5g0+BfXpTMbG47QPbmEIGU7d
X-Gm-Gg: AZFdTZcQ58cvPaN4Rb//8AmViIXFW2qF7DAsKLT7rOuLF1J2H+L5UIN4rH/zPLBPahn
	QnWrd7Ycy9R3siVyyq5NLoqaQ2gp5E97iWCt1OSZbW8cN4quOjuDAsDllDrzjQ/NJ7gi8eNpDN4
	rkklsVxfxgQb90vjjA9xgBsK8aMonfCeCrNK3QHWWL6ACGCvvlFQDQ4oN7nGK/Roxvvysmea2jG
	9t3GvFScvMaLT0cTV3BNFkKev93mm759EF2fXx5iOr/NujDmsn0vGsJfuE5/iqWTT/ILUGfADBn
	uLxqFEHstNSeYX/YvgoeOaxfaoa33UbDxVmnsqNP9+fenuzHLd0H8TVapsvyYaw5bGS1SmXw/dO
	nLFWlDheMNmhglCoWUbkUhX1LCHSZ/voZzZZckkOYnr5W1EhZaVBIKWXYdqzpoYRiXASaxFLSjL
	oAB/aYgzB95w0jQFTTxpJYm4hXVMNZfi8P1DyDBLG681EUJudnUaf54v7Q2sHTQYK54kUrKMhNY
	m70p69KTwMcXS7tXOUc9vudxxfCx2MlSx7JDgvfjbibkp4Wj5Hxl3Pwj2N3fv2OnRGrAPtOTYbZ
	tSj1WBY5/2z1jZwkxu1RcY5+INF9ZyPa4jBP
X-Received: by 2002:a17:903:2984:b0:2ed:e22b:77a2 with SMTP id d9443c01a7336-2f03f1ea587mr410109805ad.55.1796216841227;
        Wed, 02 Dec 2026 05:07:21 -0800 (PST)
Received: from localhost ([2403:2c80:6::1032])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f120769sm203363875ad.57.2026.12.02.05.07.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:07:20 -0800 (PST)
Date: Wed, 02 Dec 2026 21:07:16 +0800
From: Cody Kang <codykang.hk@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-phy@lists.infradead.org, linux-clk@vger.kernel.org, robh@kernel.org,
 conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org,
 olteanv@gmail.com
Subject: Re: [PATCH v4 01/16] dt-bindings: display: spacemit: add K3 Saturn
 DPU controller
Message-ID: <6fff3e7d-fa23-46ca-a537-3c696212a731@gmail.com>
In-Reply-To: <sashiko-outbox-239590@kernel.org>
References: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
 <20261129-k3-display-v4-1-ce6cf7988202@gmail.com>
 <sashiko-outbox-239590@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_050722_277586_A884B048 
X-CRM114-Status: UNSURE (   6.31  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-0.8 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 29 Nov 2026 12:36:55 +0000, sashiko-bot@kernel.org wrote:
[...]
> [Severity: Low]
> This isn't a bug, but clocks and clock-names are normally listed before
> interrupts and interrupt-names in the properties, required, and examples
> sections to match the canonical property order across DT bindings.

Won't fix: there is no such canonical order. Most in-tree DTS nodes and
bindings list interrupts before clocks, and scripts/dtc/dt-check-style
passes on this binding.

Cody

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy

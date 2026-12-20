Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43E58606A338
	for <linux-phy@archiver.kernel.org>; Sun, 20 Dec 2026 16:06:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=a6b1LgBl;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GI537Ckz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=aGcHnqdz9Hehd2+B9ej6Ex93uQgj/YPo4TAqj8DyVmM=; b=a6b1LgBl93S7HZFhjbLxyCQQWk
	4WYns3U8wi88ZJxUTELxWnjclIcAJuVpw5eKL1SbU5nI4J1pbSZv99/QrYac+zr5vzH8G0M2EGZTj
	lDSCCE46FEFzfknDA38ohL8gfSYQrybUBDfIgJZRHGYpkxoD2HfY5FH9oXU6LjU7PA3kBp46iHr55
	5CV0vAB+3gR8wAT4CCTsIZe8eTPvMjpH4M2Pmdli1VzM4CkquGntd9LEmala1fqFqPSVe+JtxtLru
	q1umd+iJ4/NDpGRiQEnzUTAdrQa2HNq4Hskcy/IQyMcblI9iIrfCplbGLPO1AWwwNr42RjGz9KPcr
	53aiOY3A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfJQD-00000006WWS-3cLd;
	Sun, 20 Dec 2026 16:06:05 +0000
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfJQA-00000006WVk-471A
	for linux-phy@lists.infradead.org;
	Sun, 20 Dec 2026 16:06:04 +0000
Received: by mail-wm1-x32b.google.com with SMTP id 5b1f17b1804b1-4bd8323bf3fso3311595e9.2
        for <linux-phy@lists.infradead.org>; Sun, 20 Dec 2026 08:06:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797782761; x=1798387561; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9AMNTkYYsoq6QxRlHgPy2e295xrxAOc1jPnSZ7dxB2g=;
        b=GI537CkzUOmtpKq5Kny1qfWWOSqRZ+J/jDZILw50jYSVS9n6XELfCHxjCwIfmuAV03
         8hVpjLv+wJdgXPuLOJ2UDzgGmRSlnDm0GNNnGDGImhW7NJBC4Hcr49HkBdnlBZgtCcQV
         0PRQYOaN1IoaxJ2PRIwSUKrWXJmoLvVM6BwNXrdi7Q5oy9mR5Uc5+SYKULIz77zIuADK
         XJ5B+6KY46smI0HtImY5frbfIkuQNvWTmQNF7KsjbZ5FGHenAZ0ppElZGCCELw8zBl6U
         5Tljkk9LqS557tDOPpDLBClGsLhJRbAauW2NCLGkQoN5QlTbvPqdLXdMPNumi1lSzYm9
         /qdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797782761; x=1798387561;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9AMNTkYYsoq6QxRlHgPy2e295xrxAOc1jPnSZ7dxB2g=;
        b=lGrUCO0t1PcF8bzLGDrIePlKZdR0mXtIgk+q5w+MZib14GFAmkjUHYwvYNO+m6MvGc
         HY5/5NSfI9pCNAvHrZk6vVpwbLyhwTNpAZ7INggmdg+QLAqe9vdnOV5f8E3GwoQASv86
         RHNT0f4XCRLmQ9Eovcgyd8TJmws1hQbVYUhcMHH82rkR//fgwfXwRbqx9kxon19AHcv/
         sZOBEI+fTks0G3sETbf/OODeTPBTVxl7yFECxvzBwoPEbuKPwBLke+MrGr36shsarYfG
         jv4CUqwa0l0bo9iuOTgcFyLdF3ZNQ2HIeIDLEezPuW/AR4mD646yWhZYubAn3eUUcAMR
         mWmg==
X-Forwarded-Encrypted: i=1; AL+hErFTGHkgS5zM2GZnpm68Fx3B3fpTlHFP5eXeJ0WvUulGS0/ynHDxgVbUeqoFNTxMPKAxiWyN09iVh74=@lists.infradead.org
X-Gm-Message-State: AB4q+uFZqCykx8QghVKQ+D9+V734TW1KQ53aPXIn2H8fTjWh12ArqoR1
	CVX2TCBvrvKTY++igoJuCIWDz0TbCaZfRVuiI3QS3YSfMhDxWcVibr2z
X-Gm-Gg: AZFdTZfOXTVpGYxJj+8oGLaDanq3yteZMSGgJZoqjOvF2AeP2uUe84uts39wYZgH3Xq
	R9Zc0mXjJNvH95h1mlkcW+2ApGPOdzUQhERND7Tr+0BMWgunzyFNzkFXuvXvVVwbOlALcvBoeSx
	Nv0JVFcxze//p39KpWlk7Qnd3RZbqMrpoePIuz6/BIdU6syLMwrhYu8Ld3sTxUCg7awYBtGyxHN
	p5Mb95BdurhLSeriWE/EPDlMd2eFV6kKc6ySzQ6sAi9yqPL9PPLfjyOkxbJXtGF81O9pwvXUW9A
	3aSBijcFoXxpXHEcxajWE1MFB7rffdTbJaWchgJ8dx1KzKMpKCwDAbloL2u5lEfCledg7+DqrOY
	4qhwZ0zv8HVXRFxjESIr0cRiHnq077CG7GBeySjhP1sdGzGqD6MB/3wKuZL+GZsadZJ8vcvBNK2
	QizwsiiM6nQo4OdniUg4Oh83jYuHIxrQW8dstIoLwQusyuesMQ8sPMEP4q4RpcOrOmHnb7oA0Vt
	qrRajlD9fBBa0GsfakVIrbpCSBDUFS0JPVOzM8fgOT7Mhov1UyEOvCzTisbIBDMPeeSVqjye/FT
	SNtQcCdb1mVpSwKprYbz377KryS52nLdNoA03LuRr7eDE8/Ah5+xMuN9n1zuZfopayDRYZVc4aK
	3oaITS66iust08lFZauf79yvjqFS/o5YQzzs=
X-Received: by 2002:adf:e007:0:20b0:4ef:88e1:cea2 with SMTP id ffacd0b85a97d-4ef88e1cf96mr3491307f8f.2.1797782760441;
        Sun, 20 Dec 2026 08:06:00 -0800 (PST)
Received: from ?IPV6:2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3? ([2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1cd03dasm10251208f8f.55.2026.12.20.08.05.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 08:05:59 -0800 (PST)
Message-ID: <82057631-d47a-4d65-bcc3-08049c8b1d3a@gmail.com>
Date: Sun, 20 Dec 2026 18:05:56 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 00/23] arm64: dts: qcom: Add initial support for Camano
 and the OnePlus Nord CE 4
To: Aditya Choudhury <mail@inferno0230.in>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>,
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>,
 Jassi Brar <jassisinghbrar@gmail.com>, Srinivas Kandagatla
 <srini@kernel.org>, Amit Kucheria <amitk@kernel.org>,
 Thara Gopinath <thara.gopinath@gmail.com>,
 "Rafael J. Wysocki" <rafael@kernel.org>,
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>,
 Lukasz Luba <lukasz.luba@arm.com>, Herbert Xu <herbert@gondor.apana.org.au>,
 "David S. Miller" <davem@davemloft.net>, Robert Marko <robimarko@gmail.com>,
 Guru Das Srinagesh <linux@gurudas.dev>,
 Viresh Kumar <viresh.kumar@linaro.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Wesley Cheng <quic_wcheng@quicinc.com>, Frank Li <Frank.Li@kernel.org>,
 Bartosz Golaszewski <brgl@kernel.org>, Krzysztof Kozlowski
 <krzk@kernel.org>, Georgi Djakov <djakov@kernel.org>,
 Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
 linux-pm@vger.kernel.org, linux-crypto@vger.kernel.org,
 linux-usb@vger.kernel.org, dmaengine@vger.kernel.org,
 linux-mmc@vger.kernel.org,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
 Abel Vesa <abel.vesa@oss.qualcomm.com>,
 Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
References: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
Content-Language: en-US
From: Andrei-Lucian Bogza <andreilucianbogza@gmail.com>
In-Reply-To: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_080603_094065_0FC24C2B 
X-CRM114-Status: GOOD (  11.07  )
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-6.6 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Aditya,

I tested v3 on a second SM7550 phone, the Motorola Edge 50 Pro, with a
board file on top of camano.dtsi (not posted yet) and your clk v2,
pinctrl v4, rpmhpd, interconnect v2, remoteproc v2 and UFS binding v3
series, on next-20261210.

It boots to a full userspace from UFS. GCC, RPMh clocks, TCSR, TLMM, PDC,
SMMU, IPCC, AOSS, SPMI, SCM, GPI DMA, both BWMONs, cpufreq-hw and both
TSENS blocks probe, all eight CPUs come up, USB 2.0 works in peripheral
mode, the four remoteprocs boot, and suspend to RAM with an RTC wake-up
after 30 s resumes cleanly. I did not test perf, QCE or ICE.

Tested-by: Andrei-Lucian Bogza <andreilucianbogza@gmail.com> # Motorola Edge 50 Pro

Two things I ran into on this phone. Neither is a bug on the OnePlus:

1. Node labels. The Motorola bootloader applies a Gunyah device tree
   overlay at boot that targets the labels "firmware" and "arch_timer",
   and it refuses to start the kernel if they are missing. camano.dtsi
   has both nodes without a label. Could you add them?

	firmware: firmware {
	arch_timer: timer {

   The overlay also expects the SCM node to be named "qcom_scm"; I keep
   that part in my board file.

2. Reserved memory. The stock Motorola memory map differs from
   camano.dtsi in three places:
     - ADSP: 0x2400000 in size on Motorola, 0x2900000 in camano.dtsi
     - camera: at 0x9e600000 on Motorola, 0xa1b00000 in camano.dtsi
     - rmtfs: allocated dynamically on Motorola, fixed at 0xd4a80000 in
       camano.dtsi
   I override adsp_mem from the board file and that works, so nothing
   needs to change for me. I mention it because these three look like
   vendor choices rather than SoC properties.

The test setup and this report were prepared with the help of an AI
coding assistant (Claude); the results are from the device.

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy

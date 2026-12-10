Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BB66606A325
	for <linux-phy@archiver.kernel.org>; Thu, 10 Dec 2026 11:16:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ot7xMx/4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NLM6O7tx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XxKHezO2xgbl7VbYhSl6THnO9uq231sFRrSrpPe1OpQ=; b=Ot7xMx/4NtGI3fsIhKdZWKV0nU
	cFOeIywuOs/D5kAnB9JOhY/asxG2OY7w5KRES1XQuOa0gbgvV+vF2gsJE6qeGPWiBUpe7B+IlOwAQ
	5G0oU5a30hBn4keo2cDZ7hff+d15PLI8j4dBCFTwZrCzFS1i3eS2QeB7f7y5EjisaQJ2NSZ4VR3Jf
	Lis21nwz1wKAgRmpIxFm4tKnDZ3a6GhizkLn+ANWI+CAxLKxnDAM97sFad05IuP6KyW1Qw3jeMeO+
	v8rsuOsQitVA0vYpOlOvaefuU/LUSpcSAIqRVqhl15iNqDBfz9oi8sx/YWqlJTwbshQMt4d2Lk7k7
	R+zoKXCw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbc84-0000000EhqI-0ZwI;
	Thu, 10 Dec 2026 11:16:04 +0000
Received: from mail-dy1-x1335.google.com ([2607:f8b0:4864:20::1335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbc81-0000000Ehou-09vJ
	for linux-phy@lists.infradead.org;
	Thu, 10 Dec 2026 11:16:02 +0000
Received: by mail-dy1-x1335.google.com with SMTP id 5a478bee46e88-386d1859e1cso712030eec.0
        for <linux-phy@lists.infradead.org>; Thu, 10 Dec 2026 03:16:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796901360; x=1797506160; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OvUcwbAuScXrxzhoLr1uPODNTXTkPAopGFY5jt84cNo=;
        b=NLM6O7txR8TzkEzkfqJIcX1Tr+WLIi/mAwRkqnQQ67d9Bk02c91CM3KN7I/Ltb6cy3
         OcvXnz+PqYyVLyfZefF47Ycifd6VPhxZvd1NU5qT6BQqp9aPskMnTSPMc8qtTHcjsjpC
         gmDV90ws8vvCCid21yJFcBTxr08njVDgCxgcYrK9vgmBfuEHFMDY4yYh9FORN641NAbI
         CbBHFIZwW8LHXQ12jiDi+kEPcyeRWEXUEJPIc4UviBCSscNByR4Xp1NeiOCgp76Gha1e
         Fn4vpdBl7780qxx6v8Diw7Lk4ZjgGusEPhidH21fIU38J3pW4IoAMSoFLTqPdcYLUfyg
         eO6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796901360; x=1797506160;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OvUcwbAuScXrxzhoLr1uPODNTXTkPAopGFY5jt84cNo=;
        b=niZ32nAehFvSPGhFLVdkEtZGgwEnQBbz7cvVXXvjsSYKQYYbCTwm18FSkjhoUHEYra
         m/OHQf5ggrFMa4DUva4ZuYmM/JDFZ2SyzK/3qiKnE0u3uuaiLPYxxS1yqUK8GfdhYFje
         u//+cRoxf298WEoFufq4KJH4LYF9fgsxzy47TJaqmYZjl9hEI3rDUMERSP/WM0uqIzzI
         IxsA83a79bvlRvFiiMZtK1HNavieZbi/Zo8f6pJXfNzIlBL7MMBDtiP14pYPmgIJJltv
         xhTHAzu+Ey3625WrR47/siWJGH9+9o80zCUgAbTE5cSDw/jlRRtuGkai+1reblMnStuL
         ygBQ==
X-Forwarded-Encrypted: i=1; AL+hErF4iTfN/rV++4Jc2p1SIDZWh/L7HdbUJE44ZuD/B78sG5qQhY/3FrPzRr9rR8lPcq1eqo2nPnBypIk=@lists.infradead.org
X-Gm-Message-State: AB4q+uEilGTT9Rs6PTqesd0AREzcqHdDVe9CsOG97YCB0VuscAVge4sf
	AnpdNLt2vWDE3454+dU0K3gKDKNl1eV8y0OqfSrQuAporxc58xhzE+9l
X-Gm-Gg: AZFdTZfYpY3IkBoPtxSkwdLTpdSql92spWj+OgbU0Hm4ShGQsRnv4wDeZ6fgd4VUzw+
	gvmkXI6XFpddlUoo1Lw4nyFOmTo4HkFFtVvGn6iWvRwEmacHeMHIpxaYZWy0KR+S08dmkQHMPVF
	n9g/Sx0FTBLmVOFrUVUaE6Gpo/f5KkhfQcRhKCm4QwsqqQeU/htruYVXjDWd9+TZINPGg0XAgLF
	NI/+a6bGlsNi+ZfwGzy3xIEKYvqLc5xdSWUns4R8tneFnJ343NxYtYv+o+lk1P3Nop8BIovk0+5
	zlTFqCSAgFgENBmDLGTH4z0DXIctTQGAAThV3CRlu7Kp5avgMtw2iN3Sa9JveAOcGTWLkTbxuLG
	3Ob/Ty1VzEf9FnkysydUWlhtYrgJVzbwuFgy55fGZnkpX++K2SZ6+7RUKST4TMTinah5t9+fUja
	QFQ6QDs4EF1e/UHAamwF9SlT7fS8Mj1lzOZeZywO+8JJxDfG0RVSaM46m2IpabWLtTRRb2KNLux
	lFqzh2ty/4+xVlZMA2f4NXAc2gWTZ4VfScuRVdQrvP7tRkPmNPBwF4drn3upGh0N8+LTziuZcqE
	pHF074Tme0B1UXgy8XipJyARdbmgXHGmuDvnFJ+l+LKrcX0zHkhIb/p9Mvdg+pIoGk61McS6Vky
	d1GcWwNs5GBfEwG2z/T+3nQs/qfFUdNzkhweITKWHkOHuNacP
X-Received: by 2002:a05:7301:2a0d:b0:36d:be15:2dd6 with SMTP id 5a478bee46e88-389ccb165b0mr3500748eec.11.1796901360005;
        Thu, 10 Dec 2026 03:16:00 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa43:7765:61d0:b481:740e:d1ea])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc5d03sm17449177eec.25.2026.12.10.03.15.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:15:59 -0800 (PST)
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
To: Alastair D'Silva <alastair@d-silva.org>
Cc: Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 5/9] arm64: dts: allwinner: sun60i-a733: Add USB 2.0 host nodes
Date: Thu, 10 Dec 2026 08:15:41 -0300
Message-ID: <20261210111542.31781-1-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130011623.3475209-6-alastair@d-silva.org>
References: <20261130011623.3475209-1-alastair@d-silva.org> <20261130011623.3475209-6-alastair@d-silva.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_031601_077085_034A3FBC 
X-CRM114-Status: GOOD (  10.57  )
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Alastair,

On Mon, Nov 30, 2026 at 12:16:19PM +1100, Alastair D'Silva wrote:
> +		usbphy: phy@4100400 {
> +			compatible = "allwinner,sun60i-a733-usb-phy";

As I said in my reply to Krzysztof, I've prepared a v4 of the
binding without the D1 fallback. This compatible is already what it
needs, so please don't add the fallback I asked for earlier. The
three clocks are fine as they are.

I checked the A7Z and A7S DTBs against the revised USB PHY binding,
on top of Enzo's A733 tree and your 5/9, and both pass dtbs_check.
This was a host check only.

The bus clock part of the binding follows your 1/9 and is
unchanged, so I've kept your Co-developed-by and Signed-off-by.

Separately, dtc warns about the four EHCI/OHCI nodes when building
the DTBs:

> +			interrupts = <GIC_SPI 157 IRQ_TYPE_LEVEL_HIGH 0>;

    Warning (interrupts_property): size is (16), expected multiple of 12

They have four interrupt cells, while the GIC has
#interrupt-cells = <3>. Could you check them?

Thanks,
Vinicius

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy

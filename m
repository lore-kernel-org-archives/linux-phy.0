Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 732D7606A327
	for <linux-phy@archiver.kernel.org>; Thu, 10 Dec 2026 14:45:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Drn/+2k+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A8N9+T13
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=E8MkRjHma5G1wfMutCytuieszR455FlU5F08aRzSvMs=; b=Drn/+2k+wynT6DrWZ50tBuBpB9
	7M49swZNNhwlB73aF/BU2iZLHYmudN2DaTQjyXS+CK1I2HS9gzeinSR2UDwrLcA1zCxJ1yjUlmlzN
	GfcN+fyhxK+Kpmi4Y+uNfANMtw7yzVFZAzp8iXkriit0lC0djm8YcXqhm4Y1KxjtNpALpI8Our2sl
	I7s66u2ZQsgZhh909idwElbQOKHTRzC0mClNkEzSopnqlyD6ogKN/IwRbdDJ4Tzc3zJz5l5G8D+Tn
	avMuNT/a7BhMt2zZX79ysQZIRQDBh7aeUy0QtrXH5fGtXmQpPUoh2Krh21pXvorY+ZbdEk5YZb7NG
	SWLRrsPw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfOP-0000000FZmR-05rB;
	Thu, 10 Dec 2026 14:45:09 +0000
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfOL-0000000FZkp-3f1E
	for linux-phy@lists.infradead.org;
	Thu, 10 Dec 2026 14:45:07 +0000
Received: by mail-wr1-x436.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso1380920f8f.0
        for <linux-phy@lists.infradead.org>; Thu, 10 Dec 2026 06:45:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796913902; x=1797518702; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ngJbzwJjuc3utwKAjsamT3UQWpYoZM/ANxOgFgERggY=;
        b=A8N9+T13lp0QVGyt3uAyzqy2BipEQyLjXwwpaFamrdmVNIRGLJ4LuiWAVsapqGPsuM
         b7F0i5FeH9qdRCeoLlSdERNn3eW9DQMJS6z2EKiCrqh/928U++fxsu2mTZY+8jB1cH7t
         WqHUSC+e34WWIFPaKulnEBG5ZjNXw+2ITLx+l38WDP39RU9xVPUClzvknHGNQRLN+w7e
         7D2q+LwC/iM5h1SaKfddKga7qOl4xFNCYxD8bgYvxYTeQSo0yyY3o7J4XQIQb2ICz9y7
         rACmeq0+PLqVw1jkosd9OB2or1eg8Ncp+8vkf+PZAmI2hENf7fHE7kQBQRc/Ce+4+PJn
         hb/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796913902; x=1797518702;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ngJbzwJjuc3utwKAjsamT3UQWpYoZM/ANxOgFgERggY=;
        b=hvi+dtqvbGyCCKOcoiHMPUjXAV78JBw6bY7pk+5JQtBr01qpPUnqFUPV7GbbQM5syU
         qf2AL4yhV6py3gOpZBC4QRgRcNvyhZ5yNESqSDcOZxEWdiuWf62bhWhRuAEEwnWETZpf
         hhVvtYZ7fxKrrwj2OV+gSntvKDz3axPPWoFv934DV4tWpO5Skcd6w32amP1Hcfdj2FMk
         R6+82PN2L2n2YfwiUIJgRh/d51xK2Hd7L25m2mZWLUagwE2OQkHDVcuTb3FwJd4v8SNF
         i/fGdvHBHculqctO+TLSwH38AmjiyWAT4OLeyPQOpVnp7nfw86k/1QG102DGdDpXExwy
         j6gw==
X-Forwarded-Encrypted: i=1; AL+hErHHC6cZYBhWcSO6e/FNQ22fVhkdS8dp0rcgLKMYrfyugSex+HWZDot+2db/ke5uRjcD5GRNtnpFukM=@lists.infradead.org
X-Gm-Message-State: AB4q+uFNkNKb9wGi+2glIBYNd5oIGAkFSZFQNYUM6qpW+BYFCmtM4WGr
	ZsDPmtqkzsAI776CgmMy4oGd6kNkQTzRLWnQGSLikPXSzMpFCqx/K2Il
X-Gm-Gg: AZFdTZcqI53N9ZzzgYzZCadMjN59x8nRPSIScS4WtTxd/o11rrlsIS7Sc/fVF1lWpNX
	GtBtBkfKiDQKo0wmNkRJS40Ai+AfwxX3Eh0CZAoaAc6GP/r5BpdZs/Ab/64y90nb6LdGBLqifGg
	g6wG5o8pM2XktRttJlrjrZhNUbQy/9ZC1GgtlJG11E5kWdHrqW7ucI50ZRk5GImFB3QQ5iipljt
	M/cM9OuCMivGb9940thYBpEnlOlUdi4GyX9s/Irda8U0Rqif5UMb5uuqQyhZdUrZjI4J37/Q0/I
	9eqaEINHCG2TiLGPUyH2ePhRVUWc5vJdcFoimiQ3kEgZd/yJ4KrqJ18Srt+debodDDH4XM2DblN
	glV0U3+u4GIb38FGXoB3n4FF4d1zJeZjkTJpTU56qYTIJPJDfKJka2rMFO7qneV8ogqMtUWSCi1
	9yX7mQrTTWd7qbcAXEorhWsF/fA7WgPHd6ooa1K0yf6D4OlSwi0O/80vCBnr+UbY2bJ2w0ECYb3
	qm52XKFDfEkFeeOWj0RUmAhKwyRmK79FpKNO+6sqpVblfe0qvHqBldW3YoR9H5TGbDRxOnsZsO+
	wLnvrvCWQomrkPBAnno2nx7TVVJYpRCk7mZ0Jgzu75Qicdur74otNldx6VyebqPa
X-Received: by 2002:a05:6000:238a:b0:4a7:a52f:a2be with SMTP id ffacd0b85a97d-4e046db9c8fmr12638774f8f.13.1796913902252;
        Thu, 10 Dec 2026 06:45:02 -0800 (PST)
Received: from flare5 ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be5a66sm14148046f8f.10.2026.12.10.06.44.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:45:01 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Radu Rendec <radu@rendec.net>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
	Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-crypto@vger.kernel.org,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	olteanv@gmail.com
Subject: Re: [PATCH v5 09/10] arm64: dts: qcom: Add initial Halliday dtsi
Date: Thu, 10 Dec 2026 14:44:37 +0000
Message-ID: <20261210144437.3847304-1-lightofmysoul@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-261318@kernel.org>
References: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com> <20261210-halliday-dts-v5-9-43cdd5b695dd@gmail.com> <sashiko-outbox-261318@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_064505_986639_3A9D3FA5 
X-CRM114-Status: UNSURE (   5.39  )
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 02:37:58PM +0000, sashiko-bot@kernel.org wrote:
> - [Low] arm64: dts: qcom: halliday: undocumented qcom,halliday-tsens
>   compatible

The binding is already applied and in thermal/linux-next:
https://git.kernel.org/thermal/c/07e4cb69582e

Stanislav

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy

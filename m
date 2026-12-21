Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95D42606A332
	for <linux-phy@archiver.kernel.org>; Mon, 21 Dec 2026 04:23:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4e2CtuZi;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=mdpmTXYU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pUf+Upo9nMSy/8C8Nce5vtF5ObM2smisqnNmOccYSNA=; b=4e2CtuZiECtZI98nFM65P/q6DS
	jG3EsLuBrzWyN3nvV2aBz9TQlTOAY+gsOcrercJk/g4iAwANbenUY5N2C5kjlbQ5Tnn+jyefpxw2A
	v57rg+u79QpH6Al8kxknIeMeXJ5rO+F/XjsfMMDvMFMeyIStMacFGMUri8IO/nGNwvl3LAQQq4Im0
	gjLB6x4/syF9Msgre2YdZclrhbtWqhWfRW/OyVZIs8N6Rs6e3GkSHLMWDRi3a2H+RKfkuYQTWjH8V
	G9ySt25sW4/JRVkFGaDuKPzYbDK96aX+pwSY1xsLEp9Zd36SnhYX0oPc7oJBLYbHXURzfhLTwWYPN
	YsBUt6Eg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfUvf-000000079lp-0nyM;
	Mon, 21 Dec 2026 04:23:19 +0000
Received: from mail-dy1-x1329.google.com ([2607:f8b0:4864:20::1329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfUvW-000000079kV-1Qz1
	for linux-phy@lists.infradead.org;
	Mon, 21 Dec 2026 04:23:18 +0000
Received: by mail-dy1-x1329.google.com with SMTP id 5a478bee46e88-33fb4680717so8074448eec.1
        for <linux-phy@lists.infradead.org>; Sun, 20 Dec 2026 20:23:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797826989; x=1798431789; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CSLeNnms0uu9ydH/UX9FiGjVsYqJVSPct28k1AjSnho=;
        b=mdpmTXYUoazv33G6riVp/DDAhnyArWc5xnteOGFDgKocVJypcBaca983BRPXi2zjad
         oZrk7wlxCYmHrom+LjeoZhfYUGoljQfmo0/i0Jh3WsA1RU/EyntcViwhJP+qw8RTg/6E
         lNpU2GcjEbiMocP0iRsp1ECFWS1k3pZNC2xSfcU3wseumPM0s3KximokxjM1ZaVUbmJR
         Igfu2+4T0mUmM1tMVow3kKzikQqigpfnLBMVLdywPsbvCsNTkeQHG6IxcVp7bh1edWYe
         DSq/vYl6dI6QWUfYc3V8hM3Rgr5FGxTv5DMqQWxNEFZsPzvXp1IlCM54u/J49zWg9HaW
         gNGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797826989; x=1798431789;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CSLeNnms0uu9ydH/UX9FiGjVsYqJVSPct28k1AjSnho=;
        b=To1aLmTiJUa5IcraUPy0gKjlvB8C7qJCM2tOAueJY0vy29gItYEwC3Y//QyJAqqSpf
         0mEuHUWTVCL858L4LkmIauwko7OgH8ov4IR3+u1kKehzvCBx5N6fH8UQswycIIm+6zSF
         CwFr0+fW15LlOo26tIr/KWpgHAuJmF+ZWShnCPtsuJUVBhAAveMm9KL3BKnaT90BcCpv
         6xmp2/Om+0CjChQ7euSSn9hEpstAG3jB/5/oBzvKF/zIXD3xyyvvM0JZRr92n3HuYVOo
         LIWjjatHfxbH2LulIwnsHVceCbLTIabYD8a5HydOge5YRS/Jky6bFsGO2bRwlUI5Wl0n
         QMpA==
X-Forwarded-Encrypted: i=1; AL+hErFB6IZe9RkFUHO6aA9HGNnBa3G+xzhLhvHL8mIOQSN7pX3+/jYYAD4vxF+oaX7Qki8nlhiLD3fXNOE=@lists.infradead.org
X-Gm-Message-State: AB4q+uEXyzHHKBAnl0zhXSrMw3antOBrer5xUpu3IOo2O8FVKA0aJ0RY
	uEZGdtR8OS6Pg83AdB4SWAoGH5suL5PZSBfG55KnOFVTxuj54JyuWlpYCvzQp7n5k7U=
X-Gm-Gg: AZFdTZekHIxx11X9tAtFQBN9jTCZolkBwRxJZQeuJl7EPrsZf+G9q6lQIf5nF9nZOE+
	KkzLtAL2PCG2OBVmKOfgD/ZxmUzoteFQp1vohD3+3JbszFG0H9XYWy4HwjqRC1mS5mHCLFrLpgq
	fVe8O5rzI5fjMSf/FziZzGSNhryeGh8SBsq7vYJfe1FN1IL9vElkEVW+lf6Gnytcz9l09bm9jPM
	tHf/AiaE+vtmqzNye4V8gKsy20eTyvEuzYPh4fSvyZyUsMaIHrECZvPHLZAv7eqF5xIATxoJl/1
	FHvNNYKJwzLyU3rTfM1NndJSRIhUF7TU/FqpCBrwDQviAIO4pPQ37iLPwD2rcjer7+o/5sfEQ7f
	ffVaipZkbNLZZoqsl5gADv5AntZqn7I9yCnNmnWEkzzWZGfmA1PPXVJvGwHOYmFciYNGijPqojh
	VuHNhppIy2fdVr+ZWy3X3qwuhAYYeyzwwGgDk6dIVsS+rfzDrcU72pnTMrVAQsuH76QSvmqrbWR
	E9fk5ihHe/9jcEL6bXF7nYbLBITbfMzUQ+n518suzEKABpRsIHeaRR4hiZncrQw43j1+KNiSGG1
	H6j7dDqxd0h+se7Un2sO3+Trx6H8jXFIoa7zbC5o/1E5Tb/T7bk=
X-Received: by 2002:a05:7300:6da6:b0:38a:b193:6151 with SMTP id 5a478bee46e88-38ab1936342mr5068018eec.9.1797826988431;
        Sun, 20 Dec 2026 20:23:08 -0800 (PST)
Received: from localhost ([122.172.87.76])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a363e7csm20587670eec.17.2026.12.20.20.23.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 20:23:07 -0800 (PST)
Date: Mon, 21 Dec 2026 09:53:05 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>, Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Jassi Brar <jassisinghbrar@gmail.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Amit Kucheria <amitk@kernel.org>,
	Thara Gopinath <thara.gopinath@gmail.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Daniel Lezcano <daniel.lezcano@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Robert Marko <robimarko@gmail.com>,
	Guru Das Srinagesh <linux@gurudas.dev>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Wesley Cheng <quic_wcheng@quicinc.com>,
	Frank Li <Frank.Li@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Georgi Djakov <djakov@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
	linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
	linux-pm@vger.kernel.org, linux-crypto@vger.kernel.org,
	linux-usb@vger.kernel.org, dmaengine@vger.kernel.org,
	linux-mmc@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v3 14/23] dt-bindings: cpufreq: qcom-hw: document Camano
 CPUFREQ Hardware
Message-ID: <ayipqeqQNUI4ANQJ@vireshk-B250M-D3H>
References: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
 <20261218-sm7550-soc-id-v1-v3-14-33971f121835@inferno0230.in>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261218-sm7550-soc-id-v1-v3-14-33971f121835@inferno0230.in>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_202310_388561_1C51EAA3 
X-CRM114-Status: UNSURE (   9.13  )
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
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 18-12-26, 12:25, Aditya Choudhury wrote:
> Document the CPUFREQ Hardware on the Camano SoC.
> 
> Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---
>  Documentation/devicetree/bindings/cpufreq/cpufreq-qcom-hw.yaml | 2 ++
>  1 file changed, 2 insertions(+)

Acked-by: Viresh Kumar <viresh.kumar@linaro.org>

-- 
viresh

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy

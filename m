Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F4E3606A31A
	for <linux-phy@archiver.kernel.org>; Tue, 22 Dec 2026 23:47:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zu3WA5gA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FXBlsc4S
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Ajo75TpeTHnIS07o0BH8cIZ4S1QRKF+49uB9GplDnX8=; b=zu3WA5gAzrq3Qg2EiyVmWPKsTO
	ly2DJOokxFEMzufokIwf4cxhthhHXzu1rwymrbxDcgEGsa38YMajkmLN0aTUFYbYnBt8LIQZDvEel
	eGKeqUzSzct3029qIeDToP9b2Mpx8RFdbMexOqVNxEc7PjAJPttZKKEW6mnXXO3lK11u4YlixPlfr
	O5AK3a6sObkQGM9jjUosq3zQ4VvPDJIuGR8I+O9YYfaGFPQYTcOjNEqpm7n0/E46hNEGUrZd350JE
	HQX2ki4Ags1zAuEnwdc4QUMizvTplwCqsbqHRUx4cQ0zyt/OxxJDB2NWeC1w9uITztGxJ3oB8N7qO
	aE8+UkRA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg9Zv-0000000BnsU-166c;
	Tue, 22 Dec 2026 23:47:35 +0000
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg9Zr-0000000Bnri-2XAc
	for linux-phy@lists.infradead.org;
	Tue, 22 Dec 2026 23:47:33 +0000
Received: by mail-wm1-x332.google.com with SMTP id 5b1f17b1804b1-4bdc2ff310eso1123625e9.3
        for <linux-phy@lists.infradead.org>; Tue, 22 Dec 2026 15:47:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797983249; x=1798588049; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h04dwl49W/raH+whBFjHNc5IZhu2Y56RcDelo++7lfI=;
        b=FXBlsc4S1rRRPkBdBSofmzTyLeF5FXKgkEitpq9RtJPouY2RGp4q6MGcEjQCVN6Qdh
         QMHpyOpxPgbaxJq/NI4j/GK1ZEi10dwQRsNlJSHxxrHN9vgm+CvGwOrSL+TpIDjNO1FY
         mj9WsiX8M9al2UijW8O89Atsse32FS6wYhTdZrO4mqEe4dBci8fKHbqDfIXRuCIOrubx
         DidwUdlZXsW+RpZ/z4vYXcEJRc2lx9nJhXQzzLpk9pbvIqvMUYsuXaP1h7t25sXAsKFC
         /KbTeh0H1/EImr91lnJvY5Rq5A+frpLA2zHi1C9a38UWfyT3rcUeA0A4MJWQylRPHSMZ
         cM8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797983249; x=1798588049;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h04dwl49W/raH+whBFjHNc5IZhu2Y56RcDelo++7lfI=;
        b=rArnq/6NMx7hhkIs4hylaIEkW77Bu4N6A60htWVnA9WweEsIqup3L41/eULEjug7Dy
         X5lmm9Oi7QPM81wdktn4khFeGaPwA1Qu+LkDbHlWJrXBlRGx+H0EyN8mEyAuY9BC2hk/
         b3Z5POVrnVC+slITHgX7E+LOhCxtuRP4lg9oBmcwSVdf12RlIvlnSOpkpOXj+Ir57bSk
         LEsPDpv3XN+jeRDTL5BiaLSDyCJIoT1FByt1F9wq+1e+ZS2+89ORe3kgA2dMK3Vy/rFK
         nw7jUE7VvcFmiuZAxHK4wZJUY3K9jBwf17j5vZL/QfvcNfDF0Mun1zLfMUdjsrltdvpv
         uF2w==
X-Forwarded-Encrypted: i=1; AL+hErFah3I/NNXhCpqG3iOrg0UI2haLL9QCFRzxvXGuRwPBeGNRU1DlSHeVGnagcRpkNPpX/SxymPnk78g=@lists.infradead.org
X-Gm-Message-State: AB4q+uF+bvEFnxuhes+kofSCCn1feOUmbhnuAf1PFUsPgLugc72uBPfX
	6bwBOjiQVsGSzHG6m1aUXQPqFitmQbIUsdedQs2aA/vEovVzxO7bzD8F
X-Gm-Gg: AZFdTZesSiDvK3/41BkNoT9jUYqPU+KkRDbG5X2HLcV4HRs5+Mse7+rHWX4QIW+B9G6
	rWeUTnHqTBN27SGTeTrzAn4sFmpzES+Dto/p1guZg5t9Fx8l3By2TryB1feas/7MY5/qK4CONBN
	4nu3Yv5l6ki8/aB2uNpHcIfxNqsppLEBIOhie/Fhfwx2L3zbChrnktRofo9Hghnc0b/YgWLyJab
	F4nk4nUjDz/qnIFFcGDII27QHpJg4QFYiXPm5dGedpxK+vWPPh+xjM/rI67CUIUG+wkeVyJhYmM
	8SZklf3cohRD5rb+eRTzHqM/O9z2XiLAa6lhygOd1KQdkraml9tr1uKDhlR/WSM39LfZhY50aGz
	jDtwvOmJo5TCAjQ3PkBkvIK6/UcnInntdRVWQhosCP2vLpwU8rQMzL/WZIIuXYkfw2kAbSk/rJ8
	4uiKM+B1w3Fmf2zo1x+apR8zSvnoUpZCn3ZJHJzy77TH36BmwOuA+M3eeTP2bzgcl82ou3S8k8S
	sYNjpuF0NDWULjYsTbBKv4dvuqd+YKqNDJgsifBvIsc9Wra4GnaQL/A6zBQTKBBxY39rdevDsNF
	n2cv+RVvy9PXp2OODnv89zyovBsY+e8PakV6iJgWpQ9VPbgndxWXbA13o2HNXx0By4MGZ09LPlV
	YA5PU0PC0J6Av2oc0OGVPuMfnL2Gl0l+6tzY=
X-Received: by 2002:a05:600c:215a:b0:4bc:a43:762 with SMTP id 5b1f17b1804b1-4bdcf8934bfmr45476535e9.1.1797983249311;
        Tue, 22 Dec 2026 15:47:29 -0800 (PST)
Received: from ?IPV6:2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3? ([2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f8c51sm327424765e9.6.2026.12.22.15.47.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 15:47:28 -0800 (PST)
Message-ID: <ccbd5541-f262-4da5-8ff5-0907f39978f9@gmail.com>
Date: Wed, 23 Dec 2026 01:47:24 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 20/21] arm64: dts: qcom: Add initial Camano dtsi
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
 linux-mmc@vger.kernel.org, Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
References: <20261222-sm7550-soc-id-v1-v4-0-69333fbc3230@inferno0230.in>
 <20261222-sm7550-soc-id-v1-v4-20-69333fbc3230@inferno0230.in>
Content-Language: en-US
From: Andrei-Lucian Bogza <andreilucianbogza@gmail.com>
In-Reply-To: <20261222-sm7550-soc-id-v1-v4-20-69333fbc3230@inferno0230.in>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_154731_692894_F6FE35F3 
X-CRM114-Status: UNSURE (   6.87  )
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

UmV0ZXN0ZWQgb24gYSBNb3Rvcm9sYSBFZGdlIDUwIFBybyAoU003NTUwKSB3aXRoIHRoaXMgc2Vy
aWVzIGFuZCB0aGUKY2xrIHYzIHNlcmllcyBvbiBuZXh0LTIwMjYxMjIxLCB1c2luZyBhIGJvYXJk
IGZpbGUgZm9yIHRoaXMgcGhvbmUgdGhhdAppcyBub3QgcG9zdGVkIHlldC4KCkJvb3RzIHRvIHRo
ZSByb290IGZpbGVzeXN0ZW0gb24gVUZTIChIUyBnZWFyIDMsIDIgbGFuZXMpLCBVU0IyIGdhZGdl
dAphdCBoaWdoIHNwZWVkLCBjcHVmcmVxLCAyOCB0aGVybWFsIHpvbmVzLCBBRFNQIGFuZCBDRFNQ
IHN0YXJ0IGF0IGJvb3QsCm1vZGVtIGFuZCBXUFNTIHN0YXJ0IGFuZCBzdG9wLCBzdXNwZW5kIHRv
IFJBTSB3aXRoIFJUQyB3YWtlLiBObwpkZWZlcnJlZCBwcm9iZXMuIE5vdCB0ZXN0ZWQ6IGRpc3Bs
YXksIEdQVSwgYXVkaW8sIGNhbWVyYSwgV2ktRmksIG1vZGVtCmRhdGEsIFVGUyBpbmxpbmUgY3J5
cHRvLgoKVGVzdGVkLWJ5OiBBbmRyZWktTHVjaWFuIEJvZ3phIDzCq3JlZGFjdGVkOnNlY3JldC1z
b3VyY2XCu2x1Y2lhbmJvZ3phQGdtYWlsLmNvbT4gIyBNb3Rvcm9sYSBFZGdlIDUwIFBybwoKTXkg
ZWFybGllciB0YWcgd2FzIG1lYW50IGZvciB0aGUgZHRzaSBhbmQgdGhlIGRyaXZlciBwYXRjaGVz
LiBJIGRpZCBub3QKdGVzdCB0aGUgT25lUGx1cyBOb3JkIENFIDQgYm9hcmQgZmlsZSAoMjEvMjEp
CgotLSAKbGludXgtcGh5IG1haWxpbmcgbGlzdApsaW51eC1waHlAbGlzdHMuaW5mcmFkZWFkLm9y
ZwpodHRwczovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1waHkK

Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D40E606A337
	for <linux-phy@archiver.kernel.org>; Mon, 30 Nov 2026 13:47:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nveSu9BF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X6p/7rhR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XWkYPUzB/tstneIbzczND1nYoGYTuPmWcWZtnkri1NY=; b=nveSu9BFYNxCiZpeWZZCdGiuPw
	cRYZU3cSs4aFFg1HPZOHeKQvv9qZi2DFLTm47EDxy0dqKQjsbCvsvzkWZYyNaONIO1E/fJq1u6ZLY
	O2VScaDCXpTw3juFdTpDXu1jBPI1aexCM/jfeKYHf2H3YzepsSXtTJXDaSYbBcXE8BxezHxkIw383
	vMONLrSxH4oNaBwsiKbxNaOvtdzAHiK/RMyqBfcS3Tvo5fFII3F850fTie9OgUTPGK+f7M92eHNiU
	FtjLuL4CHrPnIYwnNa13TAjUZ51VHGebsWFHQZ/xpfkh57DEub4puKmbQSRMlAypPCHWcWIbh0Dk6
	sPri1aKA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY1j1-00000004mAS-0ezO;
	Mon, 30 Nov 2026 13:47:23 +0000
Received: from mail-ej1-x62d.google.com ([2a00:1450:4864:20::62d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY1im-00000004lrn-2ezy
	for linux-phy@lists.infradead.org;
	Mon, 30 Nov 2026 13:47:17 +0000
Received: by mail-ej1-x62d.google.com with SMTP id a640c23a62f3a-c4d28f75d62so1727213966b.0
        for <linux-phy@lists.infradead.org>; Mon, 30 Nov 2026 05:47:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046427; x=1796651227; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wBTPxC0PGPJb0ZzccTEatk6i4y8mxi4a8uE3Zjl+2mI=;
        b=X6p/7rhRmriSTDYcQtqi++pDFvEBz9Y5z/NLymCFZMLKL3JbZaJm/eLwc2FeB5AiDg
         noXih8QRz/XNUAqM7H+9RtnxH9JZ6h+FdrT2/aPzxvJ5roDeLZq++U0yKMcNgxEUO9Hs
         e7tuRle6MxpTDtjsN8AWs49J3opcRhZsgZ10VNXfb2v5CSLL5Ez66oBwCPblYEj9+MzB
         DK8o4uUBcG9sxlSH+KOuHC/Pg+1WZNfEqlXVVxRzIkDpqc15mtY2xm3d0H9cmvnP9m5+
         zUvkwA3t3SkcmE6zkuY4YggB09wvkLD0MouO5r5ipPne6buGCnKvTNzpoRnTS29CJ7f4
         28/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046427; x=1796651227;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wBTPxC0PGPJb0ZzccTEatk6i4y8mxi4a8uE3Zjl+2mI=;
        b=B6SE60xeLvYdZMlKOjark3KFwb8Vcry2kk/fnd30b5SKcuJ9geYqok1M0ESmCqlCB0
         3hJu63oauvvQSz7FkkjsHiDpue0JLhAmLCOW9OQ/qGPlw9Z+x+uIOc2nqW0G9rqMf6Xw
         AToR+SMaExFywmzODRxbbotxP+/8RAs111eO9tJUrJSto6BtQ0LVOgpRnhwjc0/A1W+v
         nNZ3gF8BIGyOhsQ+advU6+Ry0PQExyKL2MQq3H/cmGSO9ZCHILXvUXU6M2Oj+nK/w9sM
         7pPrNoxknQNevIh/nAzEsl1FaF4tbGkP9bJnzTixLDZQIEG/wT26i7a+fBcmCJKjmHuJ
         sAKg==
X-Forwarded-Encrypted: i=1; AL+hErHQKXywNusdNuKk72wFVGbPznINhvSnShFzntlzhdVXWC1//J3qBd+2qEysXsxRaJFLN+2+Cz63yiM=@lists.infradead.org
X-Gm-Message-State: APuU4Z8wwSDkU9pavReuBNHH36uUWRNGBKeCMgLx80uCGClDIR3w1xSV
	F27Ya6HnMK0pZvrHqN0tb9nAtj8QQhatR6MkJKYRNp/Xz543+yy32M9+
X-Gm-Gg: AZFdTZfzA2AB1Ec7DyR0ANdVwA6QO3Ap1APlmrpnRQ+rPC0F8dOzY5Sn3rKESa4x6/5
	FgX9mHIieaDLZU119lzNHLKBwcVXm9C/RSdmUPxTiCPoWzh+XUkDQ3C/aV+uUqEiagCx4RKWy0F
	9Pc0syY6Q2K1IOJJ6uxKNuqKAUTkxf9zAxOshrABV6IYRxlBu0N16xzDd/uddexQqXO7beyXD42
	+VVM21amg2WJevVbIrq9xVg5TsK6EhIQYd0uAYgiI5cZkn/ksJ+h9SRfat8iTikiJ/Igroev58X
	mcbMVuUSgYBAbFEbG3PZ2KW+Ug+6Rl4X4/P6MnpWZh3HfmrUwJqeZR4LWSdYyZvgl5W4GxjPxGF
	rhvPNxkPfn5fRymLgV4YMkac43ZyyDWsddqH4ZXwkOxnFixTpG5giGEewpKmJwv8u48/XXGJx9A
	hVoNA0eeRhNDia/73hjOc5qk7y1/NWXK83PBBLUzqy/bfGCqYHJ/w/6bfDK9UoJ8VWLjYw60t1J
	Wzm7Y3at+DAaT2mBY2VVR00NIf3VhoTg7zf4nfkt6qN+UnHqdWB/7tjmRVQinXsz997MsnKdFKm
	xDKiJ3btPntfNOsm3AC3WcykZZWiP8TrnMlgHw==
X-Received: by 2002:a17:907:3cc5:b0:c2e:40a0:7978 with SMTP id a640c23a62f3a-c513aace8bbmr2473542266b.9.1796046426560;
        Mon, 30 Nov 2026 05:47:06 -0800 (PST)
Received: from [10.32.31.199] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm54102610f8f.45.2026.11.30.05.47.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:47:06 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Mon, 30 Nov 2026 13:46:24 +0000
Subject: [PATCH v4 10/12] soc: qcom: socinfo: Add SXR2250P SoC ID
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261130-halliday-dts-v4-10-8bd36ef89b74@gmail.com>
References: <20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com>
In-Reply-To: <20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Robert Marko <robimarko@gmail.com>, 
 Guru Das Srinagesh <linux@gurudas.dev>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Wesley Cheng <wesley.cheng@oss.qualcomm.com>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Bart Van Assche <bvanassche@acm.org>, 
 Bean Huo <beanhuo@micron.com>, Stanley Jhu <stanleyjhu@google.com>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>, Amit Kucheria <amitk@kernel.org>, 
 Thara Gopinath <thara.gopinath@gmail.com>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Georgi Djakov <djakov@kernel.org>, 
 Sibi Sankar <sibi.sankar@oss.qualcomm.com>, Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 iommu@lists.linux.dev, linux-usb@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-scsi@vger.kernel.org, 
 linux-crypto@vger.kernel.org, linux-pm@vger.kernel.org, 
 Stanislav Aleksandrov <lightofmysoul@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796046378; l=1280;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=a5vn5DpVaT8mu1GOsOoTkuEehrYDYhqnWR4mvsXIO3U=;
 b=VU4PP8Xo7jvwC8NpcZuPR+Qbd352zlVm7J6d/6Wh6oVD11p6hMC27TlcC9zyFZFEFwhb/S3fJ
 ortYvx87E91CnpXGI4+dlQvDxgTzKbRt1MS0xBNrY+ixKuy6dFScRic
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_054710_815326_E493BC43 
X-CRM114-Status: GOOD (  11.57  )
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the SoC ID for the Qualcomm SXR2250P (Snapdragon XR2+ Gen 2).

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 drivers/soc/qcom/socinfo.c       | 1 +
 include/linux/soc/qcom/socinfo.h | 1 +
 2 files changed, 2 insertions(+)

diff --git a/drivers/soc/qcom/socinfo.c b/drivers/soc/qcom/socinfo.c
index 18105ddcf04d..72d282f17b0e 100644
--- a/drivers/soc/qcom/socinfo.c
+++ b/drivers/soc/qcom/socinfo.c
@@ -529,6 +529,7 @@ static const struct soc_id soc_id[] = {
 	{ qcom_board_id(SM7635) },
 	{ qcom_board_id(SM6650) },
 	{ qcom_board_id(SM6650P) },
+	{ qcom_board_id(SXR2250P) },
 	{ qcom_board_id(IPQ5321) },
 	{ qcom_board_id(IPQ5424) },
 	{ qcom_board_id(QCM6690) },
diff --git a/include/linux/soc/qcom/socinfo.h b/include/linux/soc/qcom/socinfo.h
index 317dcc26c504..3a3d7c7089d0 100644
--- a/include/linux/soc/qcom/socinfo.h
+++ b/include/linux/soc/qcom/socinfo.h
@@ -170,6 +170,7 @@ enum qcom_socinfo_feature_code {
 #define QCOM_ID_SM7635			636
 #define QCOM_ID_SM6650			640
 #define QCOM_ID_SM6650P			641
+#define QCOM_ID_SXR2250P		649
 #define QCOM_ID_IPQ5321			650
 #define QCOM_ID_IPQ5424			651
 #define QCOM_ID_QCM6690			657

-- 
2.55.0


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy

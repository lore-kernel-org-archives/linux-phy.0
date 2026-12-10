Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4430C606A6A1
	for <linux-phy@archiver.kernel.org>; Thu, 10 Dec 2026 14:21:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XdmTBNPK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RwcCl2gp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qHJhzdHAjl2Kv2ZPba9ARN7lor8OsBGzTNEQ+L5gq4Y=; b=XdmTBNPK0+EosRJSl7e6GhhBY0
	UdZGkA0RwDPX7a/IBpwthCLpIRhUyQMPPB2n2qgOn1pNDaUStayryZI46LhEg1O82gbC6qUZR2sEN
	Qyf7qEiqY8/uwms8MXaku6dNXdbK0aRO5AfzK/84RQRSjiXb0uJuwGsFpRhr36lfrfcCDIcdlimeg
	sAY0ZoxOI77dCam7+I8JrwGE4Ys3mViHN0zxZW141v9T3ZSNSwWKxLqT+CJkTcPg1SLarFC+NE+Oa
	vFTxtg3d3P5mDScK+FJOOt7yyd37LqHDowxpikESb/8nGP3GMR37eCEV8dF2TavNnpG8muv1NHvl0
	WX46svyg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbf1k-0000000FTBc-3eDo;
	Thu, 10 Dec 2026 14:21:44 +0000
Received: from mail-wm1-x32e.google.com ([2a00:1450:4864:20::32e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbf1d-0000000FSwe-11eX
	for linux-phy@lists.infradead.org;
	Thu, 10 Dec 2026 14:21:41 +0000
Received: by mail-wm1-x32e.google.com with SMTP id 5b1f17b1804b1-4bc1b6e4ef0so7063255e9.3
        for <linux-phy@lists.infradead.org>; Thu, 10 Dec 2026 06:21:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912493; x=1797517293; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8b3ohC3jpdkYiuwRaefCqaOLaz/crAiVxPqDCG4GDeg=;
        b=RwcCl2gpvuPVlCRgpz/3gJ2+Qpnb3ab0ldj63ppv/TLfzP4eRIr1TUrzLZvkvVlHc0
         BjQlgnw4GJqDgdX/ODmSbA3Dnj62SX+bpKyZDTENvtEiGWIbtfTO4BwzWEd+xKQKcFFK
         d0+GPLQKK9fm3zC6Nv3BdlMp0/xi6Y8K/tQlseu3mnjCXyyYQ1NBtVXD3DF2jIUU5MAy
         oOU33obPw21WgIOiUq3JMqZahvc0djQJiUqYHYU0tATZBatbymRt/woqvmusdM2Lg0Eq
         jCnhns2Rz4tzzHzegNZUhJYeIWhmQjouUF0qDcRvddvsUCgf49hRKHkv281IT7fzIRCS
         wEDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912493; x=1797517293;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8b3ohC3jpdkYiuwRaefCqaOLaz/crAiVxPqDCG4GDeg=;
        b=z8ztKzFYN3tvEBWJrnKtC7Besx1R3WnkQc4EzCiDJ1iH9/82MZnlAVUN8pOL7Get31
         DvppjRUJJo+ss8pbJvDlLw+7amlK7VRK1b3koV7xk+N0+VANU2UJ+xjZvoCMRhRGtLoS
         bnkxfl9+tykIWx1LdjWIr11ZsQADJh9Ds6/bkcdHJSL26FA1U5UevsA4wlR+mm8nUZGL
         lCo/kXV5lN5rFlVvPmcKt/oPwD5n1BRdQejR+tbPeEYu2+zSg8TPsAWoo5o+H2qoFJXF
         PqDhv7L3dX+fjrQnIHPciV7onymQ2GjMRQV8bayNdX0p8tR2Qufxyc3mpcvhk4ehIY1I
         5atg==
X-Forwarded-Encrypted: i=1; AL+hErHZHiJdJIsTf0px/lHpJMsoU2dEMdC7CVAztSvAMIVcvl71ZSqebH4mE/46CAa8CwC1wfTnptqdZZY=@lists.infradead.org
X-Gm-Message-State: APuU4Z/lkqeQZzRFOwXWfC/Ja1SBYBd90yfo3srQhP9JEN0DKiXW4hSZ
	OtsNS5j1HSSgNc9lDQnHVihNzx5ztcHHKyiuOd+zdyg1E2YEMqoT3tWf
X-Gm-Gg: AZFdTZcXoVFYAlXrHWZdEN703O5tha9jYmpRjyEkBs7naTMyulidDDUswPujlgMMrFG
	OD43bKLdjFa9pH/LNpDKWnr5t5pgjecXPjqCgkATJzzbeF9pAdsv1AGuhlhl62RLh3RJQ0KC74N
	4Z7KaYFbitUqZvBs51stx/Z0EmXrdfiSqJIZwyRgOawywSwKING5twSNR9rNbFv5mvR4DBvVDLF
	vZ7ETFZG0skVqeI62KuRSqz6Y3OAcRJhaAavzcGEzoWwQLGygMTN4H/sscDfo+mOxvd1kyZYZ9J
	2nroQbqvq8CZW70myxipg4VCNokX9b/f5eXdLpvEe9JgUjc1O+nZ/aC0dkZMp2oa55J5MnYgLjo
	ybvMHuBDqitkUEw1rq4kj0uKuCclhP90M1wp1I0Inl0kFMLd2BKCsRXjYtdBeeEiuwVkkS7Oah4
	NIqWb6meZ+oWgDRTRizjrd258tHTQoLVaBrtHu7NXfRwonDHAwM4lJ1s8VHNkGwvWbu61k2lXip
	nH8WxjJ9uL1UwcLjUKx21gaHMkSraJ522M3pNumF34OO7U9G3+PNouu5fUG+/SjZ2QZYcrezG67
	WNUJcAr0KFMRr9FvF7zxNWwpb3mST/oQ0bRH4rTrUITJfmCZcki7v8q3+NZqCTd6rZ8MxE/Kfgm
	j
X-Received: by 2002:a05:600c:3b83:b0:4bc:1f4e:ba0c with SMTP id 5b1f17b1804b1-4bc1f4ebccdmr30694645e9.12.1796912493325;
        Thu, 10 Dec 2026 06:21:33 -0800 (PST)
Received: from [192.168.10.105] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c31sm59389535e9.5.2026.12.10.06.21.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:21:32 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Thu, 10 Dec 2026 14:20:45 +0000
Subject: [PATCH v5 05/10] dt-bindings: phy: qcom,sc8280xp-qmp-ufs-phy: Add
 Halliday
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261210-halliday-dts-v5-5-43cdd5b695dd@gmail.com>
References: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
In-Reply-To: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Wesley Cheng <wesley.cheng@oss.qualcomm.com>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 "David S. Miller" <davem@davemloft.net>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 iommu@lists.linux.dev, linux-usb@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-crypto@vger.kernel.org, 
 Stanislav Aleksandrov <lightofmysoul@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912470; l=1066;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=m1sk2hA+3Nxq6t+0dlLFRrQWhQuwxbCLoMu+SE1/ne0=;
 b=TZtxs0l5jlX/tdV3NkOSVg5cQIp+kbW+dRZwweqy730O0zsLzCsOm4II9vimNB+bVfDYD7VQZ
 IMhKSOjAvzICYluZ190nux/I9bIGUYCpPjlzbR8VFLRxVQD+1RaebNb
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_062137_352377_BCA29758 
X-CRM114-Status: UNSURE (   8.10  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Document the QMP UFS PHY on the Qualcomm Halliday SoC, which is
compatible with the SM8450 one.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml
index 10435a0b5230..a42bba9b550d 100644
--- a/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-ufs-phy.yaml
@@ -28,6 +28,10 @@ properties:
           - enum:
               - qcom,qcs615-qmp-ufs-phy
           - const: qcom,sm6115-qmp-ufs-phy
+      - items:
+          - enum:
+              - qcom,halliday-qmp-ufs-phy
+          - const: qcom,sm8450-qmp-ufs-phy
       - items:
           - enum:
               - qcom,x1e80100-qmp-ufs-phy

-- 
2.56.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy

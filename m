Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8613606A6A2
	for <linux-phy@archiver.kernel.org>; Thu, 10 Dec 2026 14:21:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qXaUvEBX;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uVWJVCxC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Ef2ukLV4ZVPh+dkg/fenI6hvLZvJVSa/zuFHiiV4bog=; b=qXaUvEBXmLQmBekezBdRCKJJ7D
	SZSBk+owwR5QLGu7TqvcqnMc+FA7trELi5FLd8ObU/72F2+Mypquql+Ewtys5UsGi07vnOvhZCBLn
	BPQEeBo5rz33vHajhA0Wz6UaOSvaYdQNFg8sNLXtpmyFHSr4T4PLJjsAZRdFlORF/jqwdlwYYkuHq
	1/MVNOZkLWcpY8ybA4fq/N1VAqevlDP0XTvtC/KOwsgLgZcxiaXsKZ5xbDovVImc05TX7jLo8zApO
	LelUGHDVKxiCRUL3kupC+ipZUKuqH+IF777CA67o9rJuDSjuwEmdgJJUoWP9/+5Ieapq4rcV50JbS
	WvtOxBbA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbf1O-0000000FSjW-2qUA;
	Thu, 10 Dec 2026 14:21:22 +0000
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbf1M-0000000FSft-0r2N
	for linux-phy@lists.infradead.org;
	Thu, 10 Dec 2026 14:21:21 +0000
Received: by mail-wm1-x329.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so9573575e9.1
        for <linux-phy@lists.infradead.org>; Thu, 10 Dec 2026 06:21:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912478; x=1797517278; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NICokERb9gzSMGVq7k8tAJ1/zfPc/1eYAgiUPKei98A=;
        b=uVWJVCxCvOil41auvU7Qmaw8y/9rYWdBtDXVio8Xr9G4SQ+TbGBVVAfY+IZJ6tWnqP
         wBMjZqbpemgh9zAb5saMhMfipsp0T13mVnEa3qBXXD2cV+mJPakb/bHTzrCM6JyHzuVY
         h0vw+ulsLXk4/lSGtfAE0gLf1J6d0TZ1gRGwY1XPw/cKbmbc6Tjk02gLKpfGKRCufbc5
         R64EYSQ79V6hpFBgX/fF0AhPo22nUpAz2hmLYUpQ5DIWOb3YHCECqWDU5u0qrNfNO6kV
         FJRO4rOG3XNwLdLNzsZXYglC55nBXIMKFmy6PN8YPFFoyIIUrsV0Z4CzY/L0P2GywiVj
         +VXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912478; x=1797517278;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NICokERb9gzSMGVq7k8tAJ1/zfPc/1eYAgiUPKei98A=;
        b=j8TGIpeGLMHmv22AN2Ex1J26juq+E61gHckH7h+xkc5nJO5+x/f/IDpYiLulpe4hQu
         zQ/nGWX2KEguwtcifQOjCZVI7u+uvOH4Hc+3OUhXSUBjMKiG0wnWllq/lZHYGrWzxjVb
         gHbSotGGig9vg7oQCOnfKlxLOvUCQU+c2b0+e7cDCQLj7FkTbUXoMQV6vkPOCjxWscXn
         Z5dHU1LZI02o5EAVcxOwYIfx6ye9uho0CD+odVeVm06gYpTT+ikIPegGdptToNIHCgEn
         u9m0iloEeZVRSgS8g+sRcyd5hYLOx8trfpSJraAZyz1ZscKFYo+J636kPUsmFf0Dt+Gq
         LWrg==
X-Forwarded-Encrypted: i=1; AL+hErHmjU2kCS39nN3H6NBUMWqKUDPbl+z2nzh03nSfv9eNrY9n9TnPdNsHsZ5wGzZn+/FaQtKM3LStSL8=@lists.infradead.org
X-Gm-Message-State: APuU4Z8lKs2DY2TSwf3zl6OK1Si8IrNG/k0ewWYeRrRY6IDpr1jbkXVQ
	4T6dvTOTqdrfKmdrdvU6hTzLgnZ46IMve43oKLN+Ke/lIjv70gdo7rn3
X-Gm-Gg: AZFdTZd2qVwASKsD/Z+9fueq1oCCs88ARhLdEDqXCgxK1arxQot8W5Lj4+6LS+mEXvN
	mBbiGR2FKP2uVFnFUK6wLQgp1s94jlcUm6Yx0PJSvOAW2TSrDcDh2c9BKnHG2f6zMHQkhcEUr1V
	exNAyE0dNjm8OEzZZdVxmNiQsX8wUo2B5SjTo3UYokFiRzWwBCEx6YZmI+XX6hlLAXPV+PDMgju
	EQVzrC0ArkGH6L0K6497i9kcB8P3LpXAkkAjmAPtxuz+kP/DaQA6FqgHi0nXcG/WxgcVcJ0Edyy
	3qmysQPS45scId8cI5lC3+T2+rZ9XNDxYWl0ueDb2spt2yc8fk8mW8oRGIAQg/pzokI8yGAG92c
	Hu+xHQgdX84OuSZAsopn5THDFFo2Y9OH8UGlWHNDj1BUSRHfWtPtSWrZv9jmWwH1VcEHKJAEn2A
	svxYDClBujgvN6Hwq+kPs0JTo4SfXo8/M3fGYlt6iAj56FzxPTG7goQFvHikVVO3BdmasvU03dm
	mtQRIpPy35d2mJKzOuOhh6kVIruhvBA0bq/oE+CQUr6qcIo9nQdiiIAV6jTSG5LDJRy+yB/V8h+
	X5RBT6qZmyzkP2svZmy+FAxoNBkS5PWXQ3kVVABmH10Mc2tBbR+2neFGkUYCA+2PEnzeOIqDPqj
	lxdAapVRR+3C33soZMRNhOg==
X-Received: by 2002:a05:600c:470a:b0:4bb:ab2c:67f7 with SMTP id 5b1f17b1804b1-4bc19d60ae7mr52442275e9.8.1796912478068;
        Thu, 10 Dec 2026 06:21:18 -0800 (PST)
Received: from [192.168.10.105] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c31sm59389535e9.5.2026.12.10.06.21.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:21:17 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Thu, 10 Dec 2026 14:20:41 +0000
Subject: [PATCH v5 01/10] dt-bindings: interrupt-controller: qcom,pdc:
 Document Halliday PDC
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261210-halliday-dts-v5-1-43cdd5b695dd@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912470; l=910;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=Kip4egCvC2ShmIl9JGdEFwxfnwreF5bGvxZlW1rZN2w=;
 b=4Tfk9/RSFflOoqE8RTVKApbIG8ClOnFJW+ojwBmm+AQazZn/WVUEeTNDIxtifGTFn+DD2UqNr
 QAVT9hioRWRC7VlC0IzbOCnh3LJkVJfn6TZX33oYsJ7QLortWMBlcs/
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_062120_302183_322C8AF9 
X-CRM114-Status: UNSURE (   7.50  )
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

Document the Power Domain Controller on the Qualcomm Halliday SoC.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml b/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml
index 8401d3b48e0f..cf20041e86c8 100644
--- a/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml
+++ b/Documentation/devicetree/bindings/interrupt-controller/qcom,pdc.yaml
@@ -28,6 +28,7 @@ properties:
       - enum:
           - qcom,eliza-pdc
           - qcom,glymur-pdc
+          - qcom,halliday-pdc
           - qcom,hawi-pdc
           - qcom,kaanapali-pdc
           - qcom,kuno-pdc

-- 
2.56.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy

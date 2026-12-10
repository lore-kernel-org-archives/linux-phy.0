Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27FC9606A6A0
	for <linux-phy@archiver.kernel.org>; Thu, 10 Dec 2026 14:21:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ovxo/x7V;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lJkWqzce
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8f9BKB8HvBjxgWQJvZyvL2FGybC5qR7wbDd9NtERpZc=; b=Ovxo/x7VzXjOceuB0SmzohINGp
	67acOILrT6tZhjSVtQ8jtE3ecGl87qoV7f2EBWWEj8xgN3Ub7ojTA5Uy4tSso02DmoaEXVhLERiBp
	n1PLTxZdgK2+2afU4uiPsLS4adHoSkWfdpdacn+XVPO0N2EVHWTuM0DdSEDFsM17ffGZohHIvp2tc
	ojRg3hkcoKuGEHojc67+cibV5hy0HU01aL09tgUiCTv6CCAxCn0xHKVT1Yq20wdq2GFV+8ScXBWrV
	tzgpoVmhiOsdZ2yihpW72dTnsPgnWfqOvY+um1ug3ApQjh5gs8Jtr+BxriHyIML4PCE1YpLYQQG6N
	/gRDL+WA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbf1a-0000000FSxV-3cY2;
	Thu, 10 Dec 2026 14:21:34 +0000
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbf1V-0000000FSoP-02nO
	for linux-phy@lists.infradead.org;
	Thu, 10 Dec 2026 14:21:30 +0000
Received: by mail-wm1-x334.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so19221375e9.1
        for <linux-phy@lists.infradead.org>; Thu, 10 Dec 2026 06:21:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912486; x=1797517286; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B5MPFshmyNNb5frNlAfFeB/EX4s6XS4WaRNPpkFmhEc=;
        b=lJkWqzceRGXvieNC/zwrR+gezZlVX2GMjzkjK1N/Fri9Abi+eG4RpKbUSJXfiaAbEj
         p4yEFRvKTmSCLTJkp9McPF7f9k8/VJjqAIEYpgquhO+zMGnOJ4aK78sUW/V0SxiQpwbe
         MQJG8e84+BdRb9g8m1In09gbqX54HHXuPjJgQ3fbgxTiedZAWJDAn31hf/VV3kfXW8jM
         BN6ccEl1AQJrwmlsAQJkLp+YF3nUEuKXNDHYNActwds2Ls46gLXYAXcjflrgkDbh8EZg
         9DczW5M7AYoPdth1xUJbh0en8KjvNMDnz8f6uj+o1q90trRUpXgQXdE8PCeyOwJonoQl
         RPsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912486; x=1797517286;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B5MPFshmyNNb5frNlAfFeB/EX4s6XS4WaRNPpkFmhEc=;
        b=y+z/EHcFVujoMXeB9zD+aUQyW5AH52njfAW1UT2SuClhAzfzhqgN1kJbC7kKY4Mgbe
         Ct7WFd9imb/hgZS9YgE6eEIMvDO2tbuK2hPD3O/E//uabuuzR71OBZxAUAZXpc/dVj3u
         YoS7RW7VErrzkeHhKYKNf9gtGPwiN8O3ktKJ45/ElgEqEfOEfZuBDSrnAwsc1OMcrdAD
         z5gdqYLgcK0H5dBLxz3k4un6fSsqjdfsx7Dzunf2jTalcVLBpSLGGkPLVXUN6ERbS5Bi
         JEZKwRfItgqSnLlkqYg6GvE+U7VlcCbW41ZXaO6O/vMzG8tBJQ9ZMnnZT9TFi5rCWCSm
         0q5w==
X-Forwarded-Encrypted: i=1; AL+hErG0IfdRZP3PCtbDf5EqTFy6ttaFJy4BLac58ajxko7gvFxFsDvLn5UC5a7uVa054//9XDUfXzI1tN8=@lists.infradead.org
X-Gm-Message-State: APuU4Z9f5E4I2Caz86nduLLFdq+sD/jqOjOsTAaMYB7sj9c8/NrUmUWl
	xKml+/vSZ4nFjJBxIa+0jFxEeIcKKydVVuZCVBTWQ5SF0Jl7W+n3A/ax
X-Gm-Gg: AZFdTZcPpW/76xdS3Cex+VEHtJrFeq7zomz/FF1ecwoZNonTs+k/clG9/8yAo7hA7a1
	pIrf84gQt341knGr1hIfytSDraVzQDKXyXN1YvIYX+7QJXksKC6Gjju/Etbh4eDScFkTOMUtBzj
	Foocfp2N4p1a4kFv08YvuSOvF0DrUPyJiUOGOFR2I+keVsYyIqAWEGS7SMVjy/pHi9lfoEcQOw4
	ZaDB2DWaGPjFYewcFd4zrvD7zv8/wYWRcrWuH+dLEHaaK8952Ikxx+vJh3xrZuyG95C9Q6Xt1np
	OsXhIqh7O5R0GFVSd/o1PyI4fMo87PHxfZcJFtcJeyxKh9juHVU3I7fl3cXzCaLLhD9jNs2mnKe
	sVbxOykxGBcx0kAiXcJzxxdEZZrRsgUjS280IaqY3Xtg6jzHTTHwLG7RLXNPLKFzQyJwCJIP3Tt
	UE3Agf99uf2Ac+5+X2YnpuK8i6p4O88UML6X/FCG8iHwPlo3v7SdLnjvyCY3sBbfvUxkiJ6rJs4
	6f7fTDPUf6+Z0UWmI+DXlopucj72mSzu6x71FEoqWTRctBH66Y0FfWiizc8HpZ2lTs61gdnDJy7
	2LF8dWKYJMsyRleDE5aLxm5DuNOpf0j0ZfY/nzWVi6n9P1Si20WEPFux5vpP6dUwmz6L2ROvKqo
	a
X-Received: by 2002:a05:600c:3e14:b0:4b6:5dac:b61e with SMTP id 5b1f17b1804b1-4bc0ed34192mr105093825e9.32.1796912486172;
        Thu, 10 Dec 2026 06:21:26 -0800 (PST)
Received: from [192.168.10.105] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c31sm59389535e9.5.2026.12.10.06.21.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:21:25 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Thu, 10 Dec 2026 14:20:43 +0000
Subject: [PATCH v5 03/10] dt-bindings: usb: qcom,snps-dwc3: Add Halliday
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261210-halliday-dts-v5-3-43cdd5b695dd@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912470; l=1362;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=T6Bx+QgCplBIk44s1jvyUqq7jPtQUkU1NFN4lnle33E=;
 b=O1gySPIwtLowUedpMEFlN/aH6fNi3Ep9NiN3pyQC847Hdb5s/0i79f3A+vAMrS48nZIf50QtX
 D/TPyVjuUQ2C9PoFYD8K98j4zJ9BOaedvF9nhGpbDPZGFIw8qjycwaE
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_062129_096338_7054743F 
X-CRM114-Status: UNSURE (   7.49  )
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

Document the DWC3 USB controller on the Qualcomm Halliday SoC.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml b/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml
index dcc60562c585..1aa7a35ee226 100644
--- a/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml
+++ b/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml
@@ -27,6 +27,7 @@ properties:
           - qcom,eliza-dwc3
           - qcom,glymur-dwc3
           - qcom,glymur-dwc3-mp
+          - qcom,halliday-dwc3
           - qcom,hawi-dwc3
           - qcom,ipq4019-dwc3
           - qcom,ipq5018-dwc3
@@ -210,6 +211,7 @@ allOf:
         compatible:
           contains:
             enum:
+              - qcom,halliday-dwc3
               - qcom,hawi-dwc3
               - qcom,ipq5210-dwc3
               - qcom,ipq5424-dwc3
@@ -573,6 +575,7 @@ allOf:
           contains:
             enum:
               - qcom,eliza-dwc3
+              - qcom,halliday-dwc3
               - qcom,hawi-dwc3
               - qcom,ipq4019-dwc3
               - qcom,ipq8064-dwc3

-- 
2.56.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy

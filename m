Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25A16606A335
	for <linux-phy@archiver.kernel.org>; Mon, 30 Nov 2026 13:46:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Kp5ZTlD4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hs+XpE/m
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AQyAmPuwInx7ioSrCgkwrtFWNYO87uv/5Bn0gDKysGY=; b=Kp5ZTlD4n3i7IYrObTIcvxQoBj
	GQPjKil/SscEC4yCdg9gn6bvAwn+Sco/lHZ8QA/MBwO+/sUjnZgDHVZF0xZkv33Wj7UDbpRpffgrV
	JRsKXkDwbXqnHlNDO69HzfB0CiYZr0XvLdOpNlc04naC5z9ScdfaW/AsCnR2oK2gn2LPVMNV4CNon
	C172uG0XrxlqxunzvZYXJ2SMm2ZYnpMRKhWjhE5jW+tf+6Q3g1DirfGaiOaHOLITubna2LnditvJt
	trHirVGWMpUhcC2GS79+sl7qU2Ei8fjqABISYXS+5wlCPbNhJFdaVvJnowH/fyg5ATQxLlsnW3/FZ
	ReKVuE2Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY1iT-00000004lgg-3EuX;
	Mon, 30 Nov 2026 13:46:49 +0000
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY1iI-00000004lZG-1sO4
	for linux-phy@lists.infradead.org;
	Mon, 30 Nov 2026 13:46:40 +0000
Received: by mail-wr1-x42a.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso4841293f8f.1
        for <linux-phy@lists.infradead.org>; Mon, 30 Nov 2026 05:46:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046397; x=1796651197; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TFgqKxlazYIiygHGpDBq+o3O+fyKWKSRL7cBtsKpS80=;
        b=hs+XpE/mHJ/Tjth0j2x9Z5M6GIUspYMLT1+tzcqULeCxWlijIvmph9Ysu0jq7AzDQF
         f5nvMTSf5NbeFPABdhkXsi5YT+rKPEmpqRTPA3DqTsdLehQnU8/tTj3dA+KpF2JyIMYG
         eN3L+vd9NFOr8cDsvUZ/F09lbEtMTA+/qlKpNZuMp5nXKH29ummJ3ffE6+PVWw44QTQy
         9LOaewNuELgUDX+wBerHRA8sIawatN5JTpeXU90IydPISoj9KXvxIpEQznE7DE3VYB8M
         ufHKM8YZ+wnX53LWv99pojJQ0niAz0ATw0qy9rQK+UdV4K3PWxC1dCOJRQ73Gxqk0ac4
         mzaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046397; x=1796651197;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TFgqKxlazYIiygHGpDBq+o3O+fyKWKSRL7cBtsKpS80=;
        b=2CeXZMSV8geCRLIKjb6t+mlNpEBzbBkF7TFHxt92m6+r7oo8m+5Y7dO/BaUb+8HaiN
         NxYUn8xet3oZDy4BgRTsbD+yzAn3yNmE7dzk64eYDlW/t45H3ymYfGYZjo/kQC5ezohx
         nkk8X3OvRGp2OqsCgS+AAVj5hkFLpT8MBJ1YAYfASrpplUXqcdslSrMRSxf1suhGa3dK
         r9iMP+e3NxDGFYgHOYW1f9qNIeFLlwdu5r5Ek8dbHV68dNVNMmbPJYcO48aetpRYAMfC
         zPsY+c5TWZwvVXl9WXLxvzKNJM8p+0oGi3E6NxWPEFKHT44ewUzjjn5TOdZ9OR0NR1yO
         1WRw==
X-Forwarded-Encrypted: i=1; AL+hErHjDhpacIgzgKm6MI3nSVGr44U1h+kyiRuYo3eb5x6mHdHy6j1naJO2vOHJlAX/4k5riSrc1GM/ggk=@lists.infradead.org
X-Gm-Message-State: APuU4Z8qwxkWNc+6tYRXPUhGR8aBvhNUCIkDVUVjE/nNDg0EF2wX8Kzt
	jLRQHR/K7cnK57AsFaeaLt+05xFOmw351KzJKrxVGokIUn1kZTrJPoLh
X-Gm-Gg: AZFdTZcXTffqRw45Qr14kT4wtbFwZjQtz8iSbhZV0QxLrAID/vsC3F/1u01HIs0P3k+
	MI08V5Y6apWAksGraLrx0WQRT/xx2XDAgNlQw/PGDdBYf/Bp52La75Jkz7UmzP355lDIz6dJ43C
	eu6G+jTdARmW5nQ1ACrXv7MaxbCYjs+ESVNyRnbqKDjbycWgjrY4fuORvCx899w69E+grD/T0Ia
	soc5AVSVKL1Ci2e8jTbkdR2QVp300XF8zDAVDLz07bWHvz1KudVNgmfX+NxZTvfNPPds4qWDNjM
	PtyqRlUV3sPb959Y9rZwSLaRRti8AqCwf2Y32OoH8Rs+PWwaH31MoqRZILoRM2Rto2kL9s4n016
	FqCdPe382zkX6yF0LOsyrp4sh6kqOqbLZ3QhWSQNdWUeelj2ZaRGDT1GUaRWhq5Ppu/vi7rpHDQ
	BOKYwtdBQQhBwZWV2qpjbeRzCC8p0eqG7a0aLO/6oXdGzhwExCaiTYMPDYmeuXQAI8L1Wyr/Vsb
	J78r+hWBdSKNzZXymdAe/+2Ty8FI5CqQp8Wu3zeXpudcx2dmXBNCkHEQMxdvOnrHlQ1Dg3cTQzA
	h2GP/m1SecnxuQfhqKx/A0+7/Y+T2p36SVtq0g==
X-Received: by 2002:a05:6000:4541:b0:4aa:d196:f329 with SMTP id ffacd0b85a97d-4abb4c7afc6mr44969395f8f.27.1796046396728;
        Mon, 30 Nov 2026 05:46:36 -0800 (PST)
Received: from [10.32.31.199] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm54102610f8f.45.2026.11.30.05.46.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:46:36 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Mon, 30 Nov 2026 13:46:17 +0000
Subject: [PATCH v4 03/12] dt-bindings: usb: qcom,snps-dwc3: Add Halliday
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261130-halliday-dts-v4-3-8bd36ef89b74@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796046378; l=1362;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=rZ5xhc0Wj0SK9I/jsxkVVRd7EbEiuk5dcQZat95a7Og=;
 b=63RGW54oqAghAAcp++wpsuBx7AaMm2YFPKPJTtHulb1XqrYelvCChi0GVkk63ze1jj7up8xh8
 1TDb0wZAjkPCqLmF1W/5bM7WLbGBFdSDTZu41nxtM/+MpyGcvWqoVlS
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_054638_891072_F23F128E 
X-CRM114-Status: UNSURE (   9.25  )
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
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
index b77c02c64d45..7a8b72d2929d 100644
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
@@ -209,6 +210,7 @@ allOf:
         compatible:
           contains:
             enum:
+              - qcom,halliday-dwc3
               - qcom,hawi-dwc3
               - qcom,ipq5210-dwc3
               - qcom,ipq5424-dwc3
@@ -570,6 +572,7 @@ allOf:
           contains:
             enum:
               - qcom,eliza-dwc3
+              - qcom,halliday-dwc3
               - qcom,hawi-dwc3
               - qcom,ipq4019-dwc3
               - qcom,ipq8064-dwc3

-- 
2.55.0


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy

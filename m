Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D956606A683
	for <linux-phy@archiver.kernel.org>; Mon, 30 Nov 2026 13:46:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vpXVdLF5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HzoCTs9z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=77+rHHHF+07WlZB6m+lTZGaRrwszq2dkNzaRaGe9sOE=; b=vpXVdLF5g3qzo99zLPMq0+Aqdf
	YGSTeLCf/NSIZKuRC6mziQ0JN/ie/0t0wOLuiK3jPQPT7eX4ja1RcGQ7MafGlPAst2hCzAXNFyW5O
	7DJGCFCeOIBQkHRLHROKYtkBEYZz7NkD2krPUh56hUWOQpsgiYTdSGNjJi2iFg6q6GEsJCMyEpWiQ
	bnALJ/1a4ATq7Z8rUyIedSc6qGlqlC1GiCA04RYEwIpyQAPExrkdLjOkSpwZ96NktfEpuywE7wf6c
	ioumvBSBg92ZWS1KLRGJR77RGftL2rxk1ofJz5GVwzGkh6o14ywJ/arlkWhegISjpv6uQdFY5U+hI
	vyPAqiSA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY1iJ-00000004laa-0Oog;
	Mon, 30 Nov 2026 13:46:39 +0000
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY1i9-00000004lUn-1u9U
	for linux-phy@lists.infradead.org;
	Mon, 30 Nov 2026 13:46:36 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4a5b2be99a8so82198115e9.2
        for <linux-phy@lists.infradead.org>; Mon, 30 Nov 2026 05:46:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796046387; x=1796651187; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=drwleRdoQE3pkKiq8NvL3TA0ZreOLUUT7TR68lPFDhc=;
        b=HzoCTs9z4Ob1YxK6tQxnig6vTcVqcIN80LVyTs8tyxL5Xw8THe+QAJxEwidcfUfohG
         SjOOknnd4MU6EvO2TAjRVt98VLp8hhIVx6RVr4ZCGTqWORi/WUF/niDszH4cQIspojYu
         fInz+dnZ7iFoyljF8utLrZpcWd1Qx2dKIzkQvjCsDrCqb3iVW+zSUd2M36k+UVnY05MP
         KCFMubDZZH3hTHbMKO26ZyeroimHNwzgmZmwaP+8sghwQg7rmcgW57Ffu4f1B56PxxqF
         tlNd9g1JLMysKfbwQWDdVsfyd34fmxVsVafjmntp4+1QpnEtfUrk03l51b9zk32o6TJz
         Omhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796046387; x=1796651187;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=drwleRdoQE3pkKiq8NvL3TA0ZreOLUUT7TR68lPFDhc=;
        b=fRsFPI/J20J/yVQAbOpDGnf/25JFGUyYc2ZBX0A3zHbSUUjk7GGQNnDhJNKW5juYHa
         mJGEIkATdPm9W3hrYSE4gj54mWpz26/JN7PqTHX7HsD63JDkpEZzA6s/d4H1hJzNO4jd
         bQ6bZR6T4AirNb4XL8bsefCcpMGr4Qy3DuKMQ07W0a/ozb/x5O2/8yFOzaYKp1QKXPKu
         edmjOCw32rL/c3RTXmKAX907x66iL99va3vXhlIkefkapXl5QG2mBjYdWJNybUA9EVXQ
         uO67/LmbGuTJuRol9skRJkD6tmOgrChx/jqfbZmzjMR8pKctFl/4Dc0PZYUseEe50mwI
         KSuA==
X-Forwarded-Encrypted: i=1; AL+hErHqAQTdK7W2on1kOtc092Qw0mwHoZ/5R22u9UJEK27y91OqdfTbFVYtDGulEPVoumd4yH/cfSxzMf4=@lists.infradead.org
X-Gm-Message-State: APuU4Z8RBEXMWB7BWnNRpnkz7/tXnWWRu1EvtT15zWCmVamNqcXafKXR
	6tJS//nJNWJG7G6IOLRNu+4lT1VWssgWxVpSW+20KdZA84FE8fsV6NHw
X-Gm-Gg: AZFdTZeEzpTa4oY1G2q985lweznkrb81eToisql14xcZawnMoNA+lQdSZvSl+DbqNSo
	c+xlWQDBXA13Bqn9/XRsL1ybynLtzV6HWuFUI/dXsfUqKYMNX0pJGZRPorjoji6m/TEFdbI2ZZk
	y6HuDGJMCUFVQsbLO+jdBk3K9GGzJoOscL7Y2FIrHk3/ufVzdwzf1ke11cQVTw6JeGwCnraM3nR
	Tg+WE7yYjdfHg1xlyaJwhNbcn9zB52NrHZpY22fDwmxoixsCuE6S/+Nli1E5oA8Z9xPWz5SWhJ9
	jtgR2LVbParX8QmeNrJFZFZNfRqn0yw+OMqqO6+L4fRCdTYCY3oIjL8BYf+OfsAiXGxTItlDbYI
	PrJ70cDhqaea/XIESkpxT1eiBoEq51wt1OrLQGoTtgzwTF8y+E8e78SQOnuPCR7mWQF/7k3r7s9
	fpYhKgYsF/xTqL4lJCRH5RImbksicTuK01pGC1Ozg0OPW/4WTW+7v2Ucy5Z+5Br2zrweTGCrNNB
	9staDU2cFgbRYCve68AOfvcRA5NzEy51wp/SJbEIE3zGh1IGDLeTSesH0fcgJmAc1tusklCRtJv
	o0oE1uZeBJkglkkUorz4UpEqQ9/BXgEDOSRqpA==
X-Received: by 2002:a05:600c:46cc:b0:4bb:6f41:399f with SMTP id 5b1f17b1804b1-4bb888236a3mr695890895e9.24.1796046387490;
        Mon, 30 Nov 2026 05:46:27 -0800 (PST)
Received: from [10.32.31.199] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm54102610f8f.45.2026.11.30.05.46.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:46:27 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Mon, 30 Nov 2026 13:46:15 +0000
Subject: [PATCH v4 01/12] dt-bindings: interrupt-controller: qcom,pdc:
 Document Halliday PDC
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261130-halliday-dts-v4-1-8bd36ef89b74@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796046378; l=910;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=TIEe9N/cyAzKgpuoZBtDZhrBfZnBIMsVZBId/jMf7sU=;
 b=rEZ5A5Jk5Y9C0QCucITkftTgHHuBiyDror+kWFc+JuROQgIjqiU2Tg8C1IW9iSHBqIcPc5aWs
 qJBrw/KbYMgAMRWpV7z1bXEpS+hLB9XOboXJ2MSae4WOU45Mb7gbYiG
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_054631_356801_BC3C1534 
X-CRM114-Status: UNSURE (   9.36  )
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
2.55.0


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy

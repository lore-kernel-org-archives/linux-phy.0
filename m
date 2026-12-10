Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C582860A2606
	for <linux-phy@archiver.kernel.org>; Thu, 10 Dec 2026 14:21:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IEQYaH9e;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fWPRHV+Y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=IF2P/D/ylDiiNLK0H7kvmkEbU6JmSM11b8a1UOWm68o=; b=IEQYaH9e1JxTih6Ksf0Ruh03H8
	zD1o0ur2ZTOeMhtp8CUuUri9Eqrmog0b5DIeOEBQpYpmptX7GmwibXiTTfc5Ic9R2ziR4cqD6lCVg
	HZdMIR8KgdRSZhOGgzHVTfVHRK2Ue1ufr0fUCKFQ32D054SM+gvEZJegrb6XhWb0ZGnL05eVvbl8K
	RiuGvtof0KhwryJfSJWgwcDj+muVOnDI8xAxNZaurTyXJIsIcQ1xfl4bR21SXo0gtVmzZnee/4xgl
	FLkx04nRcdcuvlE4l/1nMqOif0yknrsEniIvf5Y7mIj6gG9d1VZmUvzDP/TIzBZqKG+drnh9s3Rc3
	79wuE5Yw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbf1l-0000000FTD2-235U;
	Thu, 10 Dec 2026 14:21:45 +0000
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbf1g-0000000FT2V-0pQA
	for linux-phy@lists.infradead.org;
	Thu, 10 Dec 2026 14:21:43 +0000
Received: by mail-wm1-x32c.google.com with SMTP id 5b1f17b1804b1-4bc1b6e4ef0so7064155e9.3
        for <linux-phy@lists.infradead.org>; Thu, 10 Dec 2026 06:21:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796912497; x=1797517297; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C+FB9qQkQiUEgrB6mLd+Jt7nEklo5eLW/2uiK/Xel+Q=;
        b=fWPRHV+YqzkvLlcj/Xh3kOlF6G2xxDsQLe2qLPaG0Kk9LpF0P7YYVkFmheuknyUKk4
         hm2v+Hc9uTRiEJFjyvyilBZUeU3t52wgEcVHiLpLqjwE9T84nIkvuOMpGMXmtOFQgHby
         4OLaJNZHoAuYW4JgMoYUm0KXY6OActS6dcBBW0mUGOHEGGoaIZuCoGR0y3KP8iaexaUQ
         3TalAxhM2nWHdO9oEjf9WL05edrX3q+JQ5JYwpfGwLJax63yLjpgp1MM8h7+7HEPz9yW
         C7Oug0pEeXvMA7x/3Mpre3petELgigms20mWSmWQWpo/e3zAuHwv+VZFlueur7WrUZdZ
         laeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912497; x=1797517297;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C+FB9qQkQiUEgrB6mLd+Jt7nEklo5eLW/2uiK/Xel+Q=;
        b=qbZDBq6L4f1PyUWruJtIGHcTYUnKuAiLbHgZHPHA6c+uFmuenzQG7Aaz6tYFZQ4ER7
         J1K/MgQ28WKZhEHB0n3s9o5HqbnK3qCrMxoFGawvzxWp7FE9pIEyk9FadcqOVrwOoEAb
         vCYg4sRoe4X7bfEVGJ5i85Xi5VrH4DHrIEzOzZ3ogvrhm3PYRG2Ld1uWqvlaSganfzu1
         bzzY+Y3EelHRnLk5Zpx8GYxhaNzMnH+w+QO1AXU3At74bwR2pT0cekK9Itegj0oVkMyH
         L8i/i+8CfYV6hpB+H76EXI2HmxwAacgl4PEMrCe9b0sfhA8qGm4WsX61QKGBnR/TTcdP
         lbEA==
X-Forwarded-Encrypted: i=1; AL+hErGtFDzk3rD7CUV/2f0FoaQM1+pMWmYeJ6cXjn/sNDYxTRfrHTCX89oxYGfkhmPJLPLb5S0TkT/iHHU=@lists.infradead.org
X-Gm-Message-State: APuU4Z+BGBrYPAEWKZ+JVVWkRFcp0K6V4pFCJHttpLb5cQivk+s/Low+
	rVVfkiO3Fr3EHbJ0O/q2r4+Xyp3TICvGIu0CmTI9ovcJNwJimDpXwP/r
X-Gm-Gg: AZFdTZeBJQeW7UEojt3nNIqlWMwIOiS9W1L5lYhUD+SqMNlwx4dVh0xlKKV+gOoii/y
	hZY3RYKmblBQZpX7HFsRcZiLkpvb+GDFf8kza8jklcEGHNCqwXOCVrj2kOXAgWsFjYUXnOUJUSd
	It5EhojYDjrertrOEjjqXvP7K2pVlJjRuE7ApGY+ZJMgRE+IHdyrs3p550gRZxmE9LFBcBCLuDb
	oQ4/opmKDadAlPxr+yy/1vfh3iuSlHfBXXnzkKjyNHX2wgrJdUtY4D5ufJtjAHPb8HvuX08Pjtp
	FOQWZUFuM7uM8ZOwJ7uXwHjlJUDPbi6eYp6d+wXb/HSwIubWDNgp6SiKnMIV5DM26+zf+LrETWn
	A2Z4bAuaDiS5JPB504UK0qXW18FO37fNj7L8OsU3FHgTOsNLnP2kAf79E2uO4AkwhZ+Mf+N6iEP
	8Eq5T3zPQlW3SyUlEz3pw3seoW5AHFZ6tpUGqcv9mhBrECAaBDT69rss02pnTd/kAHkCaxWX5os
	VJ1SBv+UTF6GiKdagpjeLO5a1u3ecXI7Z1wNVKZi8LDaUTJEwsaXp66AqBjLtqQSYgoMxtpzYhP
	ie7dKN+3A39bIW/+LaTjlbqTdqVFrsT6LKM3encKEjU6zGzJDocxFCdmjUzMceEIlGYBmpjEfz9
	yxsCPfTwFJ/UiV//PhHoqWQ==
X-Received: by 2002:a05:600c:8107:b0:4bb:aa4f:c022 with SMTP id 5b1f17b1804b1-4bc0eccb770mr115312895e9.2.1796912496658;
        Thu, 10 Dec 2026 06:21:36 -0800 (PST)
Received: from [192.168.10.105] ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1b4a9c31sm59389535e9.5.2026.12.10.06.21.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:21:36 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Date: Thu, 10 Dec 2026 14:20:46 +0000
Subject: [PATCH v5 06/10] dt-bindings: crypto: qcom,inline-crypto-engine:
 Add Halliday
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261210-halliday-dts-v5-6-43cdd5b695dd@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912470; l=1025;
 i=lightofmysoul@gmail.com; s=20261108; h=from:subject:message-id;
 bh=Gx6+oorRYQxdJ88+wpQwCGVo7rFRDE93IJC+jVTJI3c=;
 b=vHyrGsk8Xs5lXX4jMu9nh5UixIweBLHnMc7a5tiyvLVlsp/HQWXzPE+Xg5c0XnR2vmx9cttVU
 EQnauaOZ+8kB8pyGeG1XUdUJooBllDvU0xQYYE6QdPLUS2OdrrkToME
X-Developer-Key: i=lightofmysoul@gmail.com; a=ed25519;
 pk=jeRUlfmkhE53CJPoeIIXgu7rTE0ybDRH0HQrEwbydzg=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_062140_274496_B67D73EC 
X-CRM114-Status: UNSURE (   7.51  )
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

Document the Inline Crypto Engine on the Qualcomm Halliday SoC.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
---
 Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml b/Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml
index 51068bfc7af6..233edc9afcd5 100644
--- a/Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml
+++ b/Documentation/devicetree/bindings/crypto/qcom,inline-crypto-engine.yaml
@@ -15,6 +15,7 @@ properties:
       - enum:
           - qcom,eliza-inline-crypto-engine
           - qcom,glymur-inline-crypto-engine
+          - qcom,halliday-inline-crypto-engine
           - qcom,hawi-inline-crypto-engine
           - qcom,ipq5210-inline-crypto-engine
           - qcom,ipq5424-inline-crypto-engine

-- 
2.56.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy

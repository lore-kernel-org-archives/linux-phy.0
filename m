Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36563606A334
	for <linux-phy@archiver.kernel.org>; Fri, 11 Dec 2026 13:57:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Upm67ZGr;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZKXzU/o3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H8bsaDfV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QgdLM8TpWWwR5fcQHi7RrHdkEYcBeIyii6f3C/OSuTs=; b=Upm67ZGrO525tz/vlOdkoU1X+J
	wzntORzcdW4xG33ViZ0uZSD88v/wrD1mKmTcTcAj795HMeqZeWtt7tbOJg0YA+YLbWJV0IhUnGJnC
	PI18pN9FatA2g9YikXvUpBx0beAhQ3+bBNeDEtu61CEL9XLb44mtoJAjzLDbYxjiid6X7P+aMge39
	T+f1sGKyvZlNAXxUCX52sMdu891VdbkT0ee3+vAf9F4ze22VNr77EPrn8LhlP90hvyVxhaTPLDm/g
	1hA91UqyUkmZuXJ5Az1CpAmSbH1dttBJMIz1oEGmXbIqwehTCNYzDKb1twTNe94daDJaATMVVdZC1
	dzEzllpA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc18A-00000000tE3-350z;
	Fri, 11 Dec 2026 13:57:50 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc188-00000000tD9-3isA
	for linux-phy@lists.infradead.org;
	Fri, 11 Dec 2026 13:57:50 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pG8x3882442
	for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 13:57:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RMEN8asQKbx/Ar7zd/DwkqaXVO6+i/RJ4kE9Hk50+I8=; b=ZKXzU/o3otaGPlTL
	qtYboCve7T7CHHoWGQXJtUKW2pE17IzmUVqTU2NTagSkb+uQkO356NXhfYUi4R56
	Ez3dUWKwpKciRPZkt8ySRig4x1hhbYkS7rAFztjSD4t0PNlZRqi9GgcDX15hrjji
	x0dkM+yK167zLCwiNzIYI0XoYQ0V0l0vbp481GYdiQGquKWjjisjquwMYFLMVh7j
	UMibD6REmmHxeZS4zDyTr46UlApSDqJNAlgHtdFGafzyhlakEf7c2Ls1jJVQ/dTD
	qlotTDqc5suGCLsNoGmLyDdLDbzPOvatKw7k3Mo3UI3eOtvQOCzlwArAEEEmWpfC
	Ww2oFg==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbsv1j59-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 13:57:48 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e3cce972adso982046b3a.0
        for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 05:57:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796997468; x=1797602268; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RMEN8asQKbx/Ar7zd/DwkqaXVO6+i/RJ4kE9Hk50+I8=;
        b=H8bsaDfVQFfeRXCnOHEn7BpQr12Qh52FyfHhpZdZI/KnAXJsPe2zwP0IQ+ZV+/SEBR
         lW1BUTix4sfYHnjzvggM0LTACO0/3NuTHuQPZAC5DAZrx6TvYJjpv/91mkpCXdpF5T3q
         kjxFQ9vG5SrmKdwM8B8oFUTUVbIHwVht7vm2xRJMJ36+8q1eeotrisSbtX1brAsunNwc
         a1jBdp9cu4ckajgTHtPSZfbTX5Z1PyKAt3BD8WWS3HERm4dQRM0S4rotKLN+KLv6JNbJ
         3UBkEMEQvjZH6kHVxAqls7Tx9Y5q2NyYeCGl5f60gdZ0yewzoZ/HSSdBe5uHsYXzpbin
         aFKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997468; x=1797602268;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RMEN8asQKbx/Ar7zd/DwkqaXVO6+i/RJ4kE9Hk50+I8=;
        b=qasW1GnhL/BEmiZBtRr4KXdaEMOJ7bfPyydJQNFzSYyzRDnRT6OOn++iqAVhKSHrhz
         bu77Gw50t5pvI81fC+j1dI21ZjKhidrtvzABOaqqbB70clT/S7n+a+ro06VpNSSqTmzQ
         fKsCn0amBgLtdsrx+YNaoHjPSPJcTo71Mkj0oTlJyKHRVLqQmj7tt0n4Kt5IhAaXg0PR
         6TyywD+3nRvAS5XH3o/Z521tDRKU9gll+tU58jnGnAs/UXEbdinjQV0bMcYB6VfBPjSC
         QzJTWbvFjlLpP63W0SFgIKkTaYpeqPGfKIcOB4s3uUQsCiJN8r5UxwNgCnNxJxBXjF6p
         vYCQ==
X-Forwarded-Encrypted: i=1; AL+hErH++6CPi+U1IttTMZaXgyOxmU0ZaU40LDkXoVDhQvgaws6oiDb2rPzjlU59gBsOqaNo2uRhFVhOhSQ=@lists.infradead.org
X-Gm-Message-State: AB4q+uHufugeduuGVIiv2jbm8N/A543fxiW4grhAWM9JW4sH78+MUwch
	HjgbH59MCjN08hKBJyE+jwkMaIiE0uLmOwujx+9gcWwXc3VwIu614ytY/+3jg9a1eBwq3Qy6wG7
	s//C4NqYyG0QjRYVnGSRElCxp/RF+OmPo65wYmMDftw1q7bRAbaFTIKxBdHBtAO4uGZWc
X-Gm-Gg: AZFdTZeHGnOC8WoXnbmrEBlB3YlD04C8AFsstISUdqzMmfJIwY+KIXShujh1xjUtWdS
	uqboAykh1TQiYjv7Ja5D8l+PPVknu/ZnQjoZeoIcqT6KCZoZ+MRjjktuTgWeZxozMeEhuaYq8yi
	MbLwL0K9LXD0QJ6SMNMLb+c1hDn5Xhm1LFBRbBKdWXKl+uQbCWmq5Gdm1Pf4xvata15dso1Pehq
	lg0ujoV2LM43fri2cJpCHCaa/kBKzUJkKYyYtrgpPT5RteeEFtyUmBU3rn3soseyFz/zvDB1Uby
	d0P2I4tX3awRcPwy0cFyiFLeEblbgtm4eHK2QhozHC65z7kugrxmpYv+jz8U3sTeV0pGH9lrnwj
	OYbn0U7FOWqWVvyUu8KFxsALJvRnPclxrLRNabe1QbOtP7L+JmMmOfbF/nkBgZkjNnKNPzKpCqL
	enxXQ=
X-Received: by 2002:a05:6a00:3002:b0:8e0:d2ac:6ecd with SMTP id d2e1a72fcca58-8e7c7abb9e7mr3350969b3a.15.1796997467713;
        Fri, 11 Dec 2026 05:57:47 -0800 (PST)
X-Received: by 2002:a05:6a00:3002:b0:8e0:d2ac:6ecd with SMTP id d2e1a72fcca58-8e7c7abb9e7mr3350943b3a.15.1796997467192;
        Fri, 11 Dec 2026 05:57:47 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f24576b2sm1913643b3a.37.2026.12.11.05.57.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:57:46 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 19:27:35 +0530
Subject: [PATCH v4 1/5] dt-bindings: phy: qcom,sa8775p-dwmac-sgmii-phy: add
 Nord compatible
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261211-nord_ethernet_serdes-v4-1-b33a962f5daf@oss.qualcomm.com>
References: <20261211-nord_ethernet_serdes-v4-0-b33a962f5daf@oss.qualcomm.com>
In-Reply-To: <20261211-nord_ethernet_serdes-v4-0-b33a962f5daf@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796997458; l=1322;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=jofsL4BwJJyig2dExkL+ti9gB3WV6v1+AVTHScqDJ6w=;
 b=Dvmy4NXAMwC7ZQNv9bn9VINO/qWTyEVc0T+FbMAWakpZnA3iPdkE++TtZW0kD4/pDKHQ/HKzj
 oCxZIS0xN2UBne6IO7jzbIxZMXVevFTnMMXS1zc63V4lAOmZ9rviN+q
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-GUID: ca_h8ajIbU7TenZtdqqTJAO0cyP8J_i2
X-Authority-Analysis: v=2.4 cv=EttHPicA c=1 sm=1 tr=0 ts=6b1c015c cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=rKA-vH6nIFnrNyLHaiQA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NSBTYWx0ZWRfXxKzCFLjaCCcx
 Ro3JXrRz0ZjySvOzV+xq8LS3r28UHHVvl5uzZifNNVzf52IPXa0tI/g4Lryi5E9aZxnbLVIya96
 IfMNbmTfjCeWgqK321jQHmQi5WSMMHevpwXH2MYxIeo/FMCZ/Ru1+nGqmce7//Tn1JdYn7Ts+NI
 y6jLQjqF6Uu9zVP1ocShiOByApIvhVOr9ksW32ltUpaxgMacnu5wv+Dh2V6H6z7dHMCnGDoKmuA
 EtWN/CY1isN4hQr161KmudGiVBMeUbuiMkrbslhwu8Jd24I3arkRPUNMXBe+YyUCoQ9Q06XhUs8
 IBIZpOnHPMvVlJL+xGM+axoIDRPnXxL0TIG43y+mzGn4obYOIuSV46AwKKZEQpTts9L0lojWfSy
 J/1WVOYitnLOuCbK1uPHOi9+z4Hfniu79seLmaAAf0bL5L1pUyGkjCXiXylay67HnR676xRvkh2
 LfMbY6pu0kcCWtakvuQ==
X-Proofpoint-ORIG-GUID: ca_h8ajIbU7TenZtdqqTJAO0cyP8J_i2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NSBTYWx0ZWRfX1rzIuK0jg760
 qe+zXatJqA+qTnkc4cmLnkz2RxSr94kUVl4C+By2uq4iVLbkahuLslgbVm4NZ99zGf3rRVc5s8e
 Z+NyA9ANM+n8EJ3yuUZ61jO+gq+gM/4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 adultscore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 priorityscore=1501
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110055
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_055748_950306_4FE4591B 
X-CRM114-Status: GOOD (  11.21  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the Qualcomm Nord Ethernet SerDes PHY. Its QMP v7 register offsets
differ from the QMP v5 offsets used by SA8775P, so it cannot use the
SA8775P fallback compatible.

Group the standalone compatibles into an alphabetically sorted enum.

Acked-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Acked-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
 .../devicetree/bindings/phy/qcom,sa8775p-dwmac-sgmii-phy.yaml         | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/phy/qcom,sa8775p-dwmac-sgmii-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,sa8775p-dwmac-sgmii-phy.yaml
index e573abcb937d..f1dc86b2118d 100644
--- a/Documentation/devicetree/bindings/phy/qcom,sa8775p-dwmac-sgmii-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,sa8775p-dwmac-sgmii-phy.yaml
@@ -20,7 +20,9 @@ properties:
           - enum:
               - qcom,qcs8300-dwmac-sgmii-phy
           - const: qcom,sa8775p-dwmac-sgmii-phy
-      - const: qcom,sa8775p-dwmac-sgmii-phy
+      - enum:
+          - qcom,nord-dwmac-sgmii-phy
+          - qcom,sa8775p-dwmac-sgmii-phy
 
   reg:
     items:

-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy

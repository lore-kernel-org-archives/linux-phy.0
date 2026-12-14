Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0785F606A32C
	for <linux-phy@archiver.kernel.org>; Mon, 14 Dec 2026 15:44:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kvV0Lqz8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=J3Qs22Cx;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T7N1NWXv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZX04NwpTpn4UN/EapoS3y1/xsn8DOe3phEWNGt+E1Gs=; b=kvV0Lqz8Lqc1eZs/Y6N38CG1Mr
	QJvopozeEa3HzOvC3UtGfkXjF7nzXHjnF6PTjDKIYE6a63J8Nmv6G2lxHCQdQDDZM7WWO0qwyYVlZ
	ezIEpWYCDpU6qKan5KDF7UzJTrQT2gifwhAyiE+6FV/h+k+bQ+1aZ/yfrQNLTj6WQPfqX1KNIDnkK
	+lyQLQflFk1iCNFHbnWoFXi43nGXYdffbfzJ22ycoicJIaJZLeSgbTRV2LR+ELUNPAMIg6OSRaCmc
	l8ZYSRDNp5DkNGmXqm84+cGGndsjZHwZWM8oRXkRNAXOtSPvdxWTg5Wny6g/ZQuWjhyYtZ61hxBAm
	5B/VhBSA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd8E0-000000086FD-3Gbz;
	Mon, 14 Dec 2026 15:44:28 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd8Dx-000000086Dv-3ROz
	for linux-phy@lists.infradead.org;
	Mon, 14 Dec 2026 15:44:26 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDkHxX063454
	for <linux-phy@lists.infradead.org>; Mon, 14 Dec 2026 15:44:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	iUuRvF4unKsrObCfWNj6lqo+NXJ9Oyofw3yxV7JsWNc=; b=J3Qs22CxI6iv7PaJ
	WxE41cUjs59/aB411TDMmv3xQpA91yWUVJ314MVJ7EjnTaZiRddEyPsZDig852ZT
	vnf33mtsXRLz2PYnJ2aTafq/K7Mtz2uyfz3DOHDdd/8VM84IpL1mOXvy6tsdGlCI
	WYVi0fK1nPHCEFuBRu9x6K02Lkfv2FkjTcv3e1MYML1o0dFUO7GpUby/FsUzbRYa
	y2lC5ztVUiwi/2H/4rA5ev4yYXLHgdiLofOaX1VP1JX3XsOCJt6cAmCEMPYD+8c8
	E/puQcAb0wceuMwzeSwbnaL0IIwsW65FubkQPzl2pbUgcuAepuj0G7fKFoFr2AES
	ex8Zow==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjegch7yq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Mon, 14 Dec 2026 15:44:25 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55bb7f70b06so2313961cf.0
        for <linux-phy@lists.infradead.org>; Mon, 14 Dec 2026 07:44:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797263064; x=1797867864; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iUuRvF4unKsrObCfWNj6lqo+NXJ9Oyofw3yxV7JsWNc=;
        b=T7N1NWXv7YxgubkKxiGu7PZAEtHmIx/Fm+Mq3LTSUvsGV9F4+t+noapvkQYUCY+5ct
         ua54ktlP9HAQMRjHbDisZpXTlscmMUfX9ePWowDDkKpzHe/xWriJ7TlHADoO15JqoiaL
         56TfZiCYIHPOKchERUgSh2o08uA38v7DEK+4P+G0jQiHtqlUzLyMCzL1fDwdiJkKMrt+
         XCemazTZGxIGlvyKhcSvHzcqWm2ml/baSbNaKlfYJtcSCOPrR28qCavB7X2dLw24HGOl
         wtcyvzNSeeoFblpfXpHEoJfz25rmTpJ7USNVDhF3gWRu+4iUlGFYoBxdF7+PGL6HnpWM
         evhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797263064; x=1797867864;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iUuRvF4unKsrObCfWNj6lqo+NXJ9Oyofw3yxV7JsWNc=;
        b=HMbZ3hmHCHA9/5GQicFcXQdMfZiYgrJS0CNK156Qxr54Whz31waUG2Cjyr3uCy0h6I
         MK7KccQBcZIfbgbL0bOjoi+KTmqg2Vx3uM6AsKjFJ55Wa93DKYFkapRt2I3FZ6ALlO4e
         pWznimbGAmEedq9DvEpIryqkOtcxfKQQWAvvw6J8W2VPPsBmJggqyumFCHL+xaepzaBM
         eWoQ3JrjUngJBRV9Q0ArZqRgLVPOfYc5aug5C1sDzRxji+RN1UowdR9QaZ1OfLB3gaqZ
         A5Ar6gH518iwTGf4wCLAH4vGeom37U+UZO5/EbQnPCKBEUKww2hjliOw3e06CkPVfEzt
         EI7A==
X-Forwarded-Encrypted: i=1; AL+hErFff3O+nJ1aS1X5e/2X1N9XTz6roWjbHk4F8IjCEJ50rMWCUIxsQgohPCt7f8mpnWpG6CKcle/Iv/Q=@lists.infradead.org
X-Gm-Message-State: APuU4Z+hdNbIDb2bAenSXDmQ4N4YyNgyZWDxPo9UVSyp9K/d0UY2ycuV
	kB5obt7EMI9u6QNFOQ+TkSc9RZ4etQCWGjUsskAgaD5jzyH+hFB6gCNclp8u5k5TCTn2nu7zv0p
	WMW1GA5SlbAkmzoKqC5ZZvggUcIa7Jv20VPOuGjIFdutolwFPXk+P3D3qJlOaMcnwgJ6e
X-Gm-Gg: AZFdTZfMNu4YvXbS2/fUaeT/vAx1+Pe+9mVAQ6Xjw8slQqjsM2f1cwDJjybSKnKQo8/
	tVVqBWAkKCQ5KKqt/A5r+fUfYOL3Q+jTi8x5OFdkA11TY8wyYmSjH4JjrtMNyUWbtVJAhsq5eKX
	9+rATjXTo6M71gjFnJ5PYoTo1uyMuZdls8NevAnrQ6DMqfZnzmf3iCBelByStDBrWi9ji2N+jVI
	QTI3dOAULeDkRRyPtO9NY5Ehjx9eYME1brjcj5AbtptX0OEjShNyHv7nX34g3ryjoNenmf6zTQX
	c9zrFI1r42QI+TCvhME202Ywz5PPIIh8t7C0ZqC1H1IBveNorWz0qo3Bcv3X8nWcheHdAd2X7Nb
	I8wJP6dXw8tYT+RTPktpl2DsKI8+zk7WamViKTdH8bwBpN6F69vyLuQRpd2raJlIdFieR/Qgugl
	TuDK5rgW821GxWQl2rZ2AhkDmCVnOk4DMMKFFWCZtleKSvHwFXOZ75qHEcJ3bVtSpmKzphiXU7V
	g==
X-Received: by 2002:a05:622a:345:b0:55e:b0c7:532 with SMTP id d75a77b69052e-5602c18d740mr6940631cf.22.1797263064131;
        Mon, 14 Dec 2026 07:44:24 -0800 (PST)
X-Received: by 2002:a05:622a:345:b0:55e:b0c7:532 with SMTP id d75a77b69052e-5602c18d740mr6940231cf.22.1797263063620;
        Mon, 14 Dec 2026 07:44:23 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8970ee8bsm7862175e9.1.2026.12.14.07.44.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:44:22 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 16:44:15 +0100
Subject: [PATCH 2/2] dt-bindings: phy: qcom,sc8280xp-qmp-usb43dp-phy:
 document the Seca QMP PHY
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261214-seca-usb-phy-v1-2-a99213b370b0@oss.qualcomm.com>
References: <20261214-seca-usb-phy-v1-0-a99213b370b0@oss.qualcomm.com>
In-Reply-To: <20261214-seca-usb-phy-v1-0-a99213b370b0@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1127;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=7raBBpm38YLYgHRdGkblrJAft6EXx33+sGLEpQrycNc=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrIA7QnM67MBT2/Blb2HyFTgMKvXeeUuf7ve2UA
 juoJoxdKYOJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayAO0AAKCRAFnS7L/zaE
 w079D/wKLi9FbErmu4qeRQikeOHyKgYRmleyRyaiDSxR5XZjf8Jg+UBes60JxyTycuXPnmGfh/9
 PayS5vbaDiQe5MpcK2FzizVNsfbPkUDBzjPQzGHu5pmLOeWWUqd1TRrx36+86pjJP+YI7VrUABM
 GKukHM4hkZhRiTrrsbkE49qIokX9Ap1WZxOZZPjPmY9zFOiy6I9c3XNfWrFdhBkhMbLISv6qnlb
 Wd9ArK8pkJje6bt9NnFIWaXQRe+aBPudeDr96/ewAwq7AFAsALK2ZewIKCQvTwntPVOcfKkpJeU
 OedlsHXfSASZ5j/KggxEV4H5avIwXWcoXF/oJPHcB4IQgCRANuMC1RR78d8saHq6r4aAtehbgmO
 5husJmp4HU1LdMYrK1BNqmUhOhaEcfv4rWqEdTBdYnCMpg4cEJnE8Ahv5k5e25reUTZetmtqXjY
 ZvPgEubEGNkIPq8gHMfVHYWJaodHXBxlemplDBVlAMtKPeyxcqEKDgdn6x1KbFSLk6QrIDxYS/h
 EE4o1NfZMQ7RAKzSiHhh8bCq3SqAa8gElp4qg8luSrtMUOEWqciMkbs0cplKxEEdFEDJhsc1OmN
 fH3n4sdIVE7w05XH4FhF9vuFIVQGH4k/c4oTgclrNA6g51Y5uT/gK2hYqUdcuvneOHc3UU8O8ei
 0qt5vyU8iILVYsw==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-GUID: dKF7Amz3L76GiPo-38igzt1aXuZDbA7M
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2MiBTYWx0ZWRfX6nlb9jKwg4Vh
 DWr9wlVOASr2FggET94IcKkO1PhoYcxFocaUmNr80oMD1rCEguNaS1iEfFyDDizkD0dVDgd7gK0
 6LKeJKT8gTO6ANV9azz1AB4Fl3jWCYKdK/x5YYzy/ULUcf0F+3MCOZeqaLOW2GP47UCgdUTRPzm
 Gv7fqhMASCotI9baU5L4x9yGxfhIAEz/2vpj7znPAsE45iUEfO+iP32QN7GUJmQnOthdsBy1OLv
 3aaaZjoikS+x3tMkFoAs7B3RtfF1f6+h1Ku+T+qZugJTD+3MixH6apJj0RDcnezv94I63zA8cJU
 ud/YnqIx0QmoTIGWJ0mlFSCdMav0og0Ytcc7y03+hJ6qELqGTxkZvsK7RoSjHqy2O7pTP2b5DeX
 kN9nlN6TnFZRQlnPL3lhziJimnQwgEem8jv1cj2fqwcbAl7xoCO28DyiYFG8wlWJ5wVecxRZzV6
 yi48WUIJGF5dSML6WeA==
X-Authority-Analysis: v=2.4 cv=cssOAF4i c=1 sm=1 tr=0 ts=6b200ed9 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=Ja3b-lu9E4wbHkVJU7kA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: dKF7Amz3L76GiPo-38igzt1aXuZDbA7M
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2MiBTYWx0ZWRfX5KzouAt07JJB
 u2yaFoK3a/DMGmURrGLt2QUtpxh5A/M3jyyqcAGv9J4XuuC6Xtbs0tT9Wj4FWuNC0JoIiS4o5x2
 K+ZdkjoN4TkJoVmbiB3UfAKp5me06hM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 clxscore=1015 malwarescore=0
 priorityscore=1501 impostorscore=0 lowpriorityscore=0 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140062
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_074425_867117_918FED70 
X-CRM114-Status: UNSURE (   9.93  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The USB3/DP combo PHY on Seca is compatible with the one on Nord.
Document it with the Nord compatible as fallback.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 .../devicetree/bindings/phy/qcom,sc8280xp-qmp-usb43dp-phy.yaml        | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-usb43dp-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-usb43dp-phy.yaml
index 13e64fe510b8f4218bc11e1c92e87ab3b02d5ba8..be7311420153de90b7b884b13902084325cd48c8 100644
--- a/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-usb43dp-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-usb43dp-phy.yaml
@@ -28,6 +28,10 @@ properties:
           - enum:
               - qcom,kaanapali-qmp-usb3-dp-phy
           - const: qcom,sm8750-qmp-usb3-dp-phy
+      - items:
+          - enum:
+              - qcom,seca-qmp-usb3-dp-phy
+          - const: qcom,nord-qmp-usb3-dp-phy
       - enum:
           - qcom,glymur-qmp-usb3-dp-phy
           - qcom,hawi-qmp-usb3-dp-phy

-- 
2.47.3


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy

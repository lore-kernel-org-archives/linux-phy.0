Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AC0A606A31D
	for <linux-phy@archiver.kernel.org>; Tue, 15 Dec 2026 17:15:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PFPZP+HG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fFJbu6oO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SolwPI4n
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Wr25Y6raVcBJZ/aRykbPW8N1zKJbURtsxtI27YKXTAk=; b=PFPZP+HGLeQtnwFRaP8y2/jB28
	Nc+JhGSGH9SMedspZQdyrb5u7f5EyuIcCQPwhkJy9GvPB+9dGBwskkrwA/mwcK1UlqHKwiDHJKd1g
	ViFaJKuOjYvIjrtRiDRS3DA8zcE3YCcUWqo/apM7iO7OziuHqKyvtIchMS+ObDtpCK4xvSDqReaOf
	EF4uVyGSiB3EQsgc1gZsYw2GLBoa+uN99vOYzqJbhEuZ1w08FXz8G+RzslCH1426VGv4iXbySECuV
	F19kEpnJUPU45Bz4LD4ABPmztzhDlTErOPY8HwwCerp+C4N5DR2PNQJPaoSx4LxbwusczcwJEDelv
	TotTw5og==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdW7j-0000000BFcd-3RXI;
	Tue, 15 Dec 2026 17:15:35 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdW7O-0000000BFX5-0vXF
	for linux-phy@lists.infradead.org;
	Tue, 15 Dec 2026 17:15:16 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwm9U1802351
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 17:15:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	k+FftjFPBZwUrbaFGlCDaUdGkvdpbGbE9lz8My8waHY=; b=fFJbu6oOWffMoxDf
	NHC3pwrjGObRlirSEz23C8kIWKCuSxpvEBCQH/XZ7Hw0MvJxJYWdovU5HwIilRTt
	2bGon7gHPExSaY/E4VVJybdMv+vTJSn5ZhzzhCgXbxunZo7G1Zbgw7KT3BOozBJg
	PLoe1DKDvRQAMt/bKWnM3CSwTnoCHfPz3j8rYvmj+OO0+IH0GolqkLM6szrB5Zr8
	wbbKB75rFJQYEXgYiJlMoLMfPp7uNBNYdAQjdvrz5fcn5XP20q9OQRzP7ofw0sr+
	5MSQZ51rlkWVMPQAT6G8w9eHX2mdOnqhW8GKJ3z0G9DMUaslUah8bmQvjfkqMRQY
	+UyHaQ==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf40qc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 17:15:13 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-99e0ee0db35so640082241.2
        for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 09:15:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797354913; x=1797959713; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k+FftjFPBZwUrbaFGlCDaUdGkvdpbGbE9lz8My8waHY=;
        b=SolwPI4n0L5m4lRAkyxqmMxhdkpSBmWHZHYTuRhQZVBDkrgCYEqGE/fuDSy/GZOm2Z
         TaVWP7wseK4V9SsFgCbAZ06m3wkGaV3UIwMSXgU6hFS16q3FKvjtLdGXVX73olT7uOzn
         w4DCHd6QZpSk4AgaqMV9ck0KVsHqB0A+brqo4GWA6hvKTd+cHycd5RA6ovNLDJdAJ9Q5
         4gRiIVUC0fI+Y1cF0Oc3hWsNUB1TbZtH4U+gTVWz3NvZYJnY1KS+5kyVxkndNg/+PlLa
         1sW2Jn4k9+Hzyn44qUQNyhnsXI8OEZ+dr0/sw/aTa/nBVFm3SNE8EGc1TAO+WLtiKgey
         K9bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354913; x=1797959713;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k+FftjFPBZwUrbaFGlCDaUdGkvdpbGbE9lz8My8waHY=;
        b=LT1Avt78614bUpZtzQAF7HrWpmdcomP3qiGFJOgDZTpTv9Qnz/TPj2nUqV3V13cQoj
         xatSyXAS4pH3Q+Rtu62gaitvFJI4Uh/BEUsZpvvhmIyv7NYcubCRo4Ed+Dkco2nj5m/E
         /2hb37Oq3FPqcsmmiwJah9+6GDmyW7HgnFIcOhqHSIlnawr5K/zWrGD68m9LTVbKwRLO
         Dk6VrcOn3X0SmWhgtcD2y12dFXfyw5yrBSCk/mFl3DrPlDiqX84d8NCsNuVg7i/ZsXgr
         QY6yR3lFms8x4z2Rf9zku6mRoy7MEHf+MM+eKYfGg7M6xJOsgxKrwRpUpkBko4dhvdWD
         1Tzg==
X-Forwarded-Encrypted: i=1; AL+hErEvdzbggi9t7X0/ng7Lt7y+8pG/osUp2OszTyNm7Q4NaMFiW7TYQ+EbM7k6P5A3TjjjUVcb4wRBdjc=@lists.infradead.org
X-Gm-Message-State: AB4q+uEOA8FeOUvNa1415WQ25iruZ3+Y00eJMyPuTGoCz/2PKykFB/mW
	IQFpTn8iorB3pmwJFxJzKz9N3DQl8ymJDPr05NTr5v73/ud1ab6PbckAWM+cyl0aANJvN0a3Q+a
	53+0tc0zv8O2g0xjxu73qxokzfPh76ae5EIN7hFtnS2tSfreH57w3pOUolHIyRBdCqSDz
X-Gm-Gg: AZFdTZef73xRLR9rp9JOLDqMewswYE3gDMub6UW5KurU9meLyXeemlqhtaHDftOZ+Al
	chv8LWhUiD/WP0jcA75/f2imsAWJIi0QjkHWL0PoUuuG3zEZiObXHSFOGCu0k9UsO0v0c+Pt+Io
	PIp/KgDSSCDxsINjMqohV7/hXGUkqihSLO0iwdhD8+YxT1y3l2YzYsZswfluQ6CuJe+7BQtbQlS
	zxYkUkS5GZmQtsyZWWFzaDp2wcUXklazTryHmP8skd9YzmSDyAYr0b/q5LWuQaAE4cEg4S8iUgF
	vwuVMrAO9aQN3q8M0PGLK9Lw6U2O84WgpTsqaQvT6Jm0z0kZOhPTRGZiEb5Oe+H9j3bxFp9hG94
	9J6LtZSKBb6ZW8dcwFhgvAzYQxricYFmdPNF/sdDKjfpH0mo1yIc5DbAzLMDS8OH3PWRDULHv1C
	rQBr09lFAw1RTh/MGWgcS7UMXt16thdRIenCWyNPj9hNNgXBeQeFcTRQcxBZWKc9FIEB0fHAQR
X-Received: by 2002:a05:6102:3710:b0:7db:1828:d61d with SMTP id ada2fe7eead31-7dbd027bfdbmr89115137.8.1797354912747;
        Tue, 15 Dec 2026 09:15:12 -0800 (PST)
X-Received: by 2002:a05:6102:3710:b0:7db:1828:d61d with SMTP id ada2fe7eead31-7dbd027bfdbmr88983137.8.1797354911559;
        Tue, 15 Dec 2026 09:15:11 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c540272446sm599808e87.10.2026.12.15.09.15.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:15:10 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:14:48 +0200
Subject: [PATCH v2 10/14] ARM: dts: qcom: ipq8064-v2.0: use the documented
 tx-deamp-3_5db name
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261215-msm8974-usb3-v2-10-355309fd8af2@oss.qualcomm.com>
References: <20261215-msm8974-usb3-v2-0-355309fd8af2@oss.qualcomm.com>
In-Reply-To: <20261215-msm8974-usb3-v2-0-355309fd8af2@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=985;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=lyC/RhXq90tuneKyFvDopgAsaWNG76MGyNpf7nniC5g=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIXWHaonWE+E/XdX45I83QNaCV3Foo4gqDzm1d
 PRgxAfZaKqJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayF1hwAKCRCLPIo+Aiko
 1aTKCACLMyZO4gRAPTIkznKj5tUkrmwXTprcyFUS0s7bzWYkvbSKu+hRci9kOEo+ZSAhEs/7Ga1
 WYxnyT2yjGAeSGZI9IM53iCvWL8M9EvtTwMEiG82hPtw6tAWisGBVJ/XFH8zwqN2Yg+ZL/ggoG8
 FrJkVQQcrYl+YeTBqAEUH2CPrGR/yRSh9MdBTklwj6EeJvpvafDUyK8fgz1oCYWxhPUgXmyIO7J
 vyV3wazv6tnwt5jA2OAgksAqFXcRISFsVx4MzsguHW4dJNNNejppX5jS7JBJ3E2cJ06RwfuFXJZ
 pfyC6GtXal7jXz9Q2OG9+Bw0eZUfMN0BOamUeJGIe1smpzSU
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b2175a1 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=aV1aGLs9sWuR2ZrsAnUA:9 a=QEXdDO2ut3YA:10 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-GUID: kcqQusi0STS8B1swZzF62whGKluvtsze
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfXxrM2dYoy1Eh0
 VA3BI3nP2lvk9ODf49K3aTYd5pLbRDeNPyU+RelAT6vMvXUF6J0FMjt8nvsy1sn3HRIlTaqTWkc
 V/zfLpQv7HWqgDsi3Zf18oIC0AORUVKHuJSalVVYXIN5SbVuHlYLSIf4blUnKxLFJ6/KrinzSwE
 aK9HZW+n9Rq98oIYcvb9zxGD+Lk3IzhO4B8MYUyAWAC5WsAElFoS/9yw9mH7UCosTDnm4spRFCk
 W7GA3MErOmHDmzbP8uhobQl9ZwNrRLVTjj3Ngqo+ugpINhbQtDJCr4FZnMyGk1Rb6mU4FjcVGar
 AKs5wnOpounV1i/rE6tFRQXGyjgP4oCJ/WKjFHW6BRupOLiB4bY0mGCUlFj6twDnwoPewKFaXG3
 3rIxlshJTZqhtybzx4Y3VB+6QwCmrH7JhSeGeFfH539S1bhpOiQZaczRwe77ld4nDW5J1BhLdyG
 xzQU3x0R4CWms/VFmJw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfX+1OyF2iyb0ec
 sP7psNajLgZiyzH9ovqDE4ovcIC8On5RPt3Z7otXFtv0/mf8Fl7LcTZHqMriIIyVLEh672dJp7P
 B1VHexNsH+/zy2G0ABsH4mtmr2J2b5Y=
X-Proofpoint-ORIG-GUID: kcqQusi0STS8B1swZzF62whGKluvtsze
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150068
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_091514_335095_A3C0C271 
X-CRM114-Status: GOOD (  13.23  )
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The SS PHY nodes set the transmit de-emphasis override using the
undocumented qcom,tx-deamp_3_5db spelling, which the binding does not
allow. The driver now parses the documented qcom,tx-deamp-3_5db name.

Switch to the documented property name.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm/boot/dts/qcom/qcom-ipq8064-v2.0.dtsi | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm/boot/dts/qcom/qcom-ipq8064-v2.0.dtsi b/arch/arm/boot/dts/qcom/qcom-ipq8064-v2.0.dtsi
index deece92f610f..a937271e71d2 100644
--- a/arch/arm/boot/dts/qcom/qcom-ipq8064-v2.0.dtsi
+++ b/arch/arm/boot/dts/qcom/qcom-ipq8064-v2.0.dtsi
@@ -59,12 +59,12 @@ &sata {
 
 &ss_phy_0 {
 	qcom,rx-eq = <2>;
-	qcom,tx-deamp_3_5db = <32>;
+	qcom,tx-deamp-3_5db = <32>;
 	qcom,mpll = <5>;
 };
 
 &ss_phy_1 {
 	qcom,rx-eq = <2>;
-	qcom,tx-deamp_3_5db = <32>;
+	qcom,tx-deamp-3_5db = <32>;
 	qcom,mpll = <5>;
 };

-- 
2.47.3


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy

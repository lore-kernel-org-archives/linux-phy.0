Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66AC7606A31D
	for <linux-phy@archiver.kernel.org>; Fri, 18 Dec 2026 06:10:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ToofFHyC;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BSMbe4+1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a9+U0wS/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=y295PHQJQTPXk+JRFa9vymI7UYmvKKW7C/mmDlVCwCI=; b=ToofFHyCcX3boEAYrBxcV/IxYO
	xuspksIQr6WbLHci8yy+HfCRP54qsRJExzM4/Fa6znCDIGFOtwTYmZpvgl5sA2fdzh3DD8zaOkaIR
	5CmzgVxAYqfI0rDqQWQvb2NTVDeQr7spyDRAByLUCG25NBQ9AneuPmq2IIi12ge+IZ8teqx67H4Vr
	GE6jbccQgzEKFP8m72fVafMdNwvD9cKfoSCgqdVZLhocakNwBx4rtqRNc4lDnSnn0EHj7ttTdcn6R
	LcVNuqHfPwGijQpH64wickmcQrMLA+nhkBFTzrNNVXFjjWdUZYH/TMAm2KCE8PoNQlFeqiI+ME+kL
	KFpRCXqw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRAI-00000001HqN-0aZ6;
	Fri, 18 Dec 2026 06:10:02 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRAC-00000001Ho1-2sI7
	for linux-phy@lists.infradead.org;
	Fri, 18 Dec 2026 06:09:58 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3bLxB1305366
	for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 06:09:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qBNJBD2K87xLMDXwvJEuCsqnlu1GwCvunY8IHBidHU0=; b=BSMbe4+14COKQaWL
	KSEsPz08DJIQdolXj5eo7J5IVXjkLSdLuSmQo3nE6Vwcg+xuuHYYeWYCM7tjP6ij
	uFIt8qLzMJ8IMOPW1w+QiGeqmX1SHmYkW+cut7e5nzd4BlvI4DoXqtInPXP5aS+k
	vsAuuN2y0qb2bofBCvcWM360hnIsPL+PPtqg5B5xapyTYQ2pPHCYOvWFmvv2xJQo
	zxhebFwMS+DQg321O5MEEmsGwXo0qkT/Jtk/+P9R2syEDmgVSTrgHC9uYf5iWpo6
	N7iFaAS8e/Vs+5TOt3ltSjm5GYavZwvc/eiAs6Nsx1u25MECVIoVcR+lbe6hwJva
	Yfhxgg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a145b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 06:09:56 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9496ff065bcso253735385a.3
        for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 22:09:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797574195; x=1798178995; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qBNJBD2K87xLMDXwvJEuCsqnlu1GwCvunY8IHBidHU0=;
        b=a9+U0wS/qQ9wD3KrDCegKyq9T8PSMM+U12n2jTFVU5bpq8GrXh5VrWQUKoupLOqzUo
         RProep4pOjm5EjYv/q9TN/0i+Kd7o4DYTFUgx+ZHBHT6+HIFZMTHGIFahrDaP4sDA2Ym
         QwgYrIEeuzhGR5Umb629l+24TEHa/evR1eaZ7clVoF3vaI7bo936Cun9XnXARGWLe4qs
         Wd4QVVORbfoNyQ/ezK3YkGX+kORRHPWrVHz7vLtZc1TITNmXadkOCPotWGD6wxpgkGW2
         bQfHA12n+6P+LUAkKswHON2j0URIp5DJJ811VX7TQgx8aV9t6zaZiSr0PHi1tQNszzpq
         ykJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797574195; x=1798178995;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qBNJBD2K87xLMDXwvJEuCsqnlu1GwCvunY8IHBidHU0=;
        b=bTlY57UHwTSx5FjdrCG0uV93JDKVcy1rJEjZ2MaSWH8QuFnkZ1MImc76ueJyEbNeEx
         PBGl4tKC/NV8up3u0dKfc1HNbcZsVwJf1mXFIXO/pMhwT3WR0KMAAuK5rfApAfUuocCO
         rwPnlElph+XPObPRSijPgzp64PC5IfsykSOmSj2SK7Lqt8OJTNwSFKDKcvqYhumFATKh
         YBM/1X73M2zJuI2SUV1qjSoxDIXc0hSGaDk4OGx0x1gEWITr6olY1uJwq1cMGW4LbQfv
         jwXVCsd5AyJ0qJAJdcDrSjX9OQQTWAVrGhWV3L27qS4Pd0OT/qtPMBQuhN8HoyTVLgIk
         wEkQ==
X-Forwarded-Encrypted: i=1; AL+hErFV3ra83DyUEz4uj39Z1F8KE24dYcJ768eEymy1q67xT4kPrTpXS2TGUVGwmgUn6rwUADqhzVZI5bk=@lists.infradead.org
X-Gm-Message-State: AB4q+uERmSu9QP0v/Wz2Mnj5Y5wBkjeOfceP6cyqS5//mP+bSZfaZmpn
	85YJWFr+KNAPB2rDeVGIkBkmlCWLWYYlUkbLrbg/6j4EPbPSyYFzjM8cj7/HUbTH2ZEjEZSgGK4
	uQE6fko/qcWe4CsI9GY5ycmRioXp5J/rR4AhDZ9QXfaSetU20hFamfZOkke944sUVeZgH
X-Gm-Gg: AZFdTZcDCNogm7tT3ANLwG5svPxlwKlBSQ3PiCjF6k6WdKzIwf8x6PJCRrEyWrrprVT
	eJ/Tivgc2udSPbPmD005atqNERmiUHIxW8Z32V+itmgyLNUAhRNQSZQvAWvjlPq+cEdkU3Y4qLv
	O0tzZmDPsJq+tIPARR0W9goBp1vN0ArF3WkzTcHX946EPLJuxD7OF7F23y968IwY+QySCSRDiz2
	za8ssDFYnhP3TWS3dF47XWYNFOvsDb8Oinp701aZR4sOty3eDcGvlUv/073lK1n15Vevw6axdsK
	UjdAIQeusWDDXerGaWN3XMEhidD+hRDZwsL1YK75A62bVdCvYWHzuqG+F7FdVz/j1SHfNfIASrZ
	C8xSwt5X2DD1nn0CH6KgieL1hj+vMn8NPmYE5eED55ev9FSwo/RR57br8pR6tOzSBv8MsVKrJ3U
	1n+MASFBCOdzW6uVJUlA8EGjZa0npVRiWmlqbzJJUyQQC5Ej2lo9KT063IadONksVmqyJv0jMN
X-Received: by 2002:a05:620a:2941:b0:94b:939e:f7b6 with SMTP id af79cd13be357-9504d8f861amr248575585a.18.1797574194894;
        Thu, 17 Dec 2026 22:09:54 -0800 (PST)
X-Received: by 2002:a05:620a:2941:b0:94b:939e:f7b6 with SMTP id af79cd13be357-9504d8f861amr248572285a.18.1797574194383;
        Thu, 17 Dec 2026 22:09:54 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043ea42sm2219398e87.78.2026.12.17.22.09.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:09:53 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 08:09:27 +0200
Subject: [PATCH v4 06/17] phy: qcom-ipq806x-usb: fix the SS PHY lane
 override field masks
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261218-msm8974-usb3-v4-6-c57330e55b5e@oss.qualcomm.com>
References: <20261218-msm8974-usb3-v4-0-c57330e55b5e@oss.qualcomm.com>
In-Reply-To: <20261218-msm8974-usb3-v4-0-c57330e55b5e@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2147;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=AumQsUiLwdMjTH5/aI4sAzSRChMA+p64GPiW8D50LSk=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7bKOTlGgV+hDitdOjfbmE33P/VnxkemO6f8OO9XfEng+
 BNeaZ3XyWjMwsDIxSArpsjiU9AyNWZTctiHHVPrYQaxMoFMYeDiFICJVEhxMPSsfp7RJ5Eg2sgp
 FjZhWdwahwK7wsB5XutOSvYI+1xKkPIKDTg9MeSpdf7hnz1Kl2NPRr/tOzGRZ+auDfdVfwr0z9f
 vKj/X4sXLepHH9Dpr5N/Kw7uTfgf73a1LYvzQuvuT5V6v/32vpxzqdvZhK1pxR3/qS4lHfAq7Po
 qoZGmlfShbaRDYWGV92LpYUkd62UnpLxN9NNUL5j490NcVd2izGuP0k1fLuSZP8LQOSWr1qpLwE
 PXOE1ELapX7vemxZ2+zjdd2cfWWJQJTFB5vcGPvkb/56XfMj21sM3PX2Mmf+1wlxL02PyPmnNV1
 a+2Posvmf+D+cNJGW7NC1/JX0VmnBS36Z76/nlvkYlMNAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b24ce34 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=FVOrAvXCT-HG6WED1IUA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfX84Q8AE4b3QhJ
 HfJszhP/oVQp5khl00nGG2e2Qvy+WKZdHt2ET72gGPAWQJAVgtjj2vJ9pyxsfoSnT0RntEorHJZ
 3Y7NSwBLh/I8bY93XJBYhTOxOyrbdz10UP8PK8TI/T2t6Vo7bi8/japeYh2mcz4ytjmYwwlsNTP
 JU/BDcb97d6rjyMMseEFUbHp3gIJt8nXvEyWhqFHbIlAxPOGcEYhnrPQW6a9Fo6yu491fdDJIMg
 99sBuQANZ5Eq/bcteJYcYsJP64oIGr4/wKG4IzEuBiwlkMfBvmZa2QGZ5MuDZdr7Q2w22uETPkp
 sadrqpcY+OS2sUc0MKkFYVhY4W611hfp1R2Lk5TTXcn6BXTkYOGCnFNzrU4Y4yMmv/fDQqOM+zg
 j1NeCIoygMGjHV1iEfVGSe8+LVBA98zJQsVeV6n5k4diAHmONU9F5QtaQ5Pzc4nYiNlkY3L53X2
 ympzx15zGXaiOtlY3+Q==
X-Proofpoint-ORIG-GUID: w0fnvEq531xCEcTcHv_Q04STgMNncbXc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfX2uP2TzKODVAp
 SFWGJ31bRZYn1sZ2CgDT+x3l+RK0tLijquhZ1X0krrra14RDAtutk9iVPTidchezU/rYcipQWje
 ot0FSXeYFuMQbyokk5oVCXZMZKnwz94=
X-Proofpoint-GUID: w0fnvEq531xCEcTcHv_Q04STgMNncbXc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180024
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_220956_734110_92FB840D 
X-CRM114-Status: GOOD (  14.17  )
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
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

RX_OVRD_IN_HI.RX_EQ occupies bits [10:8], but its mask is coded as
GENMASK(10, 7), overlapping RX_EQ_EN_OVRD at bit 7. Clearing the field
drops the override enable that was set just before it, and since the
switch to FIELD_PREP() the equalization value is also programmed one
bit too low: rx-eq = <2> on IPQ8064 ends up as RX_EQ 1 with the
override disabled.

TX_OVRD_DRV_LO.PREEMPH has the same off-by-one mask, GENMASK(13, 6)
for a field at [13:7]. It is harmless as the amplitude at [6:0] is
written afterwards, but fix it along with the RX_EQ one and use
FIELD_PREP() for both.

Fixes: ef19b117b834 ("phy: qualcomm: add qcom ipq806x dwc usb phy driver")
Fixes: 260f99591c8c ("drivers: phy: qcom: ipq806x-usb: convert to BITFIELD macro")
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
index e3b1e7a1666f..ede53e1de00b 100644
--- a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
+++ b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
@@ -87,7 +87,7 @@
 #define RX_OVRD_IN_HI_RX_RESET_OVRD		BIT(13)
 #define RX_OVRD_IN_HI_RX_RX_RESET		BIT(12)
 #define RX_OVRD_IN_HI_RX_EQ_OVRD		BIT(11)
-#define RX_OVRD_IN_HI_RX_EQ_MASK		GENMASK(10, 7)
+#define RX_OVRD_IN_HI_RX_EQ_MASK		GENMASK(10, 8)
 #define RX_OVRD_IN_HI_RX_EQ(x)			FIELD_PREP(RX_OVRD_IN_HI_RX_EQ_MASK, (x))
 #define RX_OVRD_IN_HI_RX_EQ_EN_OVRD		BIT(7)
 #define RX_OVRD_IN_HI_RX_EQ_EN			BIT(6)
@@ -98,8 +98,8 @@
 
 /* TX OVRD DRV LO register bits */
 #define TX_OVRD_DRV_LO_AMPLITUDE_MASK		GENMASK(6, 0)
-#define TX_OVRD_DRV_LO_PREEMPH_MASK		GENMASK(13, 6)
-#define TX_OVRD_DRV_LO_PREEMPH(x)		((x) << 7)
+#define TX_OVRD_DRV_LO_PREEMPH_MASK		GENMASK(13, 7)
+#define TX_OVRD_DRV_LO_PREEMPH(x)		FIELD_PREP(TX_OVRD_DRV_LO_PREEMPH_MASK, (x))
 #define TX_OVRD_DRV_LO_EN			BIT(14)
 
 /* MPLL bits */

-- 
2.47.3


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy

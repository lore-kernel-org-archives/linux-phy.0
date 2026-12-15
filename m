Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84CAF606A32D
	for <linux-phy@archiver.kernel.org>; Tue, 15 Dec 2026 17:15:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NMbL+Mb1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZZ2vXNS8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UuU0+5Uz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rar3tmbOq/lbEUXrbogAHU6FmO6ySUomVYGyD5+Pgp4=; b=NMbL+Mb1+jAY7zQpP3W0c7/PG3
	et2vwIAv05Rqe/TZyu6Vcup2NXnXuAmvbekpRRgoUlDp1HSeWFadY+WJNBiTuCaIRgx1EKZv9ur/g
	wOflDLaTFm8zrFy3eexkvoGEeL639Box4nLK4YP5lfRmj0UmAqyhaKvd9H6eehPB6qMpa1x9wYH5A
	JJfgTcP8fRYNWtnVRwAKOmCXqQ5FJ/KVw84IUXFaGUpkgQCkYbaLbCvRELH5IM91eeV2XMItsp89C
	mh79alg0W6nWE5cHZEliwipbpDMTcbsmDTG15xFIykCeWcR7I5lL7Fi0u+ldPRtcFhhTg2nfvScTy
	JPYDqBnA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdW7Q-0000000BFY3-11EF;
	Tue, 15 Dec 2026 17:15:16 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdW7F-0000000BFUL-3ZvH
	for linux-phy@lists.infradead.org;
	Tue, 15 Dec 2026 17:15:12 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwxfJ3110046
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 17:15:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	o9u+P6gEOgJMQ/GpjtpfMXAP39rfA350kQ+iNcn85o8=; b=ZZ2vXNS8lln6amTZ
	TCxxSR7PmRIo19ek+j+7Fs38EynUssW1M2lw0pnr9iHGejpEcWIHmgXGETIOxYgA
	aDhl2JXseTs6hQO6dZsBup6oGVDPyfO7ZRrB5wfUZ1XNDAzmhTMgNVsktXHucWyq
	gubUtlYgXSVuuKmYN2xWQGKNJa3mZltIoghBQfiFFnECYd10Msc4Y/qM2SI39zYm
	wiVMo5JLjJQVTSy6VG71NWbivDO+XOPsBSLqz7i2oTgLukA8nwQO3zk/y8g18C37
	q5NpgAUVgrxALiXjd0dO+yrmDD9fXahJtKyOsArcZcnCQpAfBiHlyMBedAbvBm+D
	CrdXvw==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy434vq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 17:15:05 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7d2c7428eb2so145656137.2
        for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 09:15:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797354904; x=1797959704; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o9u+P6gEOgJMQ/GpjtpfMXAP39rfA350kQ+iNcn85o8=;
        b=UuU0+5Uz6S+2+dAS/6ePdLAUqejMQ/yQ4/6JihQZvmwOYYj3kfD/zfBCbEriQARlN0
         GIiuMqZqc9bza3SsaRoBwS8Lk4zaOAWDn6022Bs0PLmCfZn6A0AHPfEr13pPaALKebCC
         UpLPcDaBZ3ITo/36UAa958Ee0XwkR2guCfqbLrZ6sIRXj1ZXxwIQw6Nexhag/sKRQWuE
         8DadYsK50E1IKzYUSmQ+2FwurUoWewFadmMZ/5Uavcs1+ItLfykwxa3selaDuqsi/p/f
         IGMqUWvDSDoH1kJmxK/B5+0ge2VnD6qfMYufqmOaIzBehDL3pLgAjZlH1NBp0HsxY/yx
         1OwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354904; x=1797959704;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o9u+P6gEOgJMQ/GpjtpfMXAP39rfA350kQ+iNcn85o8=;
        b=PaNesHETwhZSKcvmVTlrOKsqkXOfKoQyP5QaOk4AoQcYxkG968UhYV6CYE5lm5MsEU
         ZIcnvv0zYv4+dKvfIDx5uXG2UkuMtp4BlxdiNRt/QIPjacQz9tISwiBa+jkL9G6j76ni
         CGpxDN4LYqBaIGWcsH9d+2KPwF+gQJ58TFnFla3qcEPy/26cKkv+j1m3Q12/mg4kNJVT
         +fnWSmEB4tCg2CJ7XjtOuywfrHNsuf4BWAzXhYklcosQ0ZsSLGxFKVItPYcxsYu8KNcX
         KRUHtuTmyyEsCOrcS7q61hFnFcwufRFdSQ16GYZTI1332+d6zqjoSbLfdlGSrP50fBSk
         kfdQ==
X-Forwarded-Encrypted: i=1; AL+hErFepx02OQ55BSshUzCXumEhlGvzgSvO6F+UqHtYk5wpK4HtE1/b0AAOPbY5SPOHekmwSur3ux9cy9Q=@lists.infradead.org
X-Gm-Message-State: AB4q+uHmDLEPifIkOW8U37ybKqh7n87wje7+gAkIgUz0WfVq+s/TGLTR
	mCIWppkezsJREK5qyeWfWpM5hCH5uVFPYMoIhU+IRvhPFrjXyamUVmoOY+TBhKGERc8FB5mV1Qd
	BA8+ocF5A/2aRqdrdVJk/X/dk1BxOMn3NRTCYS+9ON43dIlRMxvtMmZ5sMsHco4kPw+Hb
X-Gm-Gg: AZFdTZf/6TkF/eABxadLx6FAVLNolyVtLUKta2Xkq9jDpeDS698pB/Z8lwUor0iGJVW
	Z8g9EL5cCJWBCynhHwG5uwvjoHNRIRqi9XzauSf2D1z9UGoXUo7s5mTxi0UZU8Gia6tMi6AXCvr
	xeFXMpEvRjdDv1qnlY+PffxKntpjd1qVJoLP9TKqHjTg+s2QRgtdhx6lmSpPIBjw52pbbNAIF6l
	jBm8kUhSASVoygkQC9CGHeHmIHswImTW6gFP/QH7gNf8QWF7LpRHj1gBUivCfkVRq86sy+M0ABg
	IaBpD5SB+zZc8CqC3ZWiavVeWoKrJem1SnTBxd5l20kWgT4FNLIAV3QN6HyuCfa/lWV3D0fPH4r
	zTMSMdcLKq9vb0Oqv9Xi47zY1PANVcNMDTG0+iiTW6xF+J3lJolWyonfh7/ZEsdIMLU+LEvzg3V
	CLK/QUtUePZpeNjFC5gkQuyDhtn0Mm1Brh4zj8QX7CncLPnzi+4KaKOlMczvqF9rv86MhtAHSv
X-Received: by 2002:a05:6102:6885:b0:7a6:a24e:8140 with SMTP id ada2fe7eead31-7dbd0359316mr57688137.14.1797354904089;
        Tue, 15 Dec 2026 09:15:04 -0800 (PST)
X-Received: by 2002:a05:6102:6885:b0:7a6:a24e:8140 with SMTP id ada2fe7eead31-7dbd0359316mr57673137.14.1797354903680;
        Tue, 15 Dec 2026 09:15:03 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c540272446sm599808e87.10.2026.12.15.09.15.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:15:02 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:14:44 +0200
Subject: [PATCH v2 06/14] phy: qcom-ipq806x-usb: fix the SS PHY lane
 override field masks
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261215-msm8974-usb3-v2-6-355309fd8af2@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2033;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=UoR+glayrXKR6ILxNYjXutLiehRmDeSU4RVS4R67/q8=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7ZiaeuFnI8K8Vt63m3uF5te8nfbnmlBpWZ25Yptiivt9
 sx9ZNHQyWjMwsDIxSArpsjiU9AyNWZTctiHHVPrYQaxMoFMYeDiFICJVJRwMDRGzImTmLhw3ZUz
 qnu0c5h9jG7xrzCeqLOmKctL6eqOu3wC8w8mVnfleFjuPvvH6H7wh9qw5SzC6ay7Wl9sbt7o/px
 XXqsj3myKt82pxyo/++cHybjlbTebkrWhWOjzkwupR2atOBX5/H68vvjc9/llJ08fnGZedW+CoW
 BAbkW+yNIJMUWcXxg36habnevNmvlnz/EiyT9SU3SM+2VP5PFt093s8Ksvk4N1mfCqtdNsV4aGV
 DM/LheStuJ/GheZs/zYtPydgdd8+k595nOpqBNznfI+zno957sTUqb71MTq7PfsWNtXq2n5a4uU
 7a61DIqP/T68dJBvTd1/rM3foVT1rVTzdZZThW3dF4RdAQ==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b217599 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=6sZ6Y-uS-SGwMHtcQZoA:9 a=QEXdDO2ut3YA:10 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-ORIG-GUID: Q6EL5D60qHFAa-fALqNoONgwsKe5TKe4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfX8S5NOLm6ksoM
 OJweTehUJZGRvX9Fq8YdbOUJtKnul6mfGph/m4rZvDjj47YAAe5rlr9crWTNRd2lGdRWUQAUPcU
 Km73nX17DgEtAO7U1MLIgIanrgxZPt+Ceup0fSAr5veQhfOE1komWnqNKQyd/1bIYsSl7kMjySo
 jwT3kqnBhLR1FvNQulxVpb8PoHpYlAVtKnkQEDTAAeDlF68BNqZ3ICV7kJQ/Oh7Dn49RSGtgucd
 HdaZUbG4/lENKvH2lIJ7zubJKKTadeC79Olws74VvKmCQP+eJIZ/hriKSw/WpExYgAU0Ij6LTYf
 GeCj7NAgoJOfXlepgpAwrHSaHFvR8xldRg8rXpcqzm2a2U19ww8ATL7U3MpnKDQTLpiiyKCG76n
 ZzVdEmsPjE8NHTH758UdF59uKVkjdVhhJaoLbu7uM83HOVNKhzDzFuhoj2WT7tNx0TEl3xjiVf8
 EHpa8fhXUCzPdswVZOw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfX81/09hhabRRF
 qKP9b7KKF0ky48GXL0N8Q1Cppev0KCPHxyw3wYbsEC/MLkWZlcpuCpzWtEijyOMMJpfWSMMjuP8
 neRT4aJMb6IuJ3M0cM/Bk9RlJrmIEdg=
X-Proofpoint-GUID: Q6EL5D60qHFAa-fALqNoONgwsKe5TKe4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150068
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_091510_053637_CAE97EC4 
X-CRM114-Status: GOOD (  14.90  )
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

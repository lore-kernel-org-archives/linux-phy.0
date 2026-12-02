Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11E5B606A32C
	for <linux-phy@archiver.kernel.org>; Wed,  2 Dec 2026 10:01:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LUvM6L/C;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=SgfzxaVT;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AhTD+9FD;
	dkim=neutral header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WkkAZK5H
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=lXg+zz/f/+Azq0Z8o3MwALyiejNZuINprFIQDrnOWtQ=; b=LUvM6L/CaQQUCNmy5QB8zehprs
	LtsGV3jinIFA5m1KymeoBGEMThs/jJjvQn3F6LeZXjxh8Qdq5bmU2Jq2TACjrM7NEn9TpLEDtyo/4
	ihl9RrpSlYkDX1ZN/FMB14MpjJK4AjNctdJKuIqK7WY6rdCnWB1Enw9u1u/n/MlkiwWewTV5nH13b
	xD8bB/iCEgl8Yjs0zNx+7B8y0Sh+Q/DkGILUkUFTii6iDhX6UOWoc7mQadwdkNYb88/BNrvMGpSNV
	8udN1VaqxLa5OPfuTBHIiT0UOPcGCOp/BcTo8uEW2IPB43vNeP/c70kuiV0BBZkxR/jf6nEo39f7p
	XXQKLR7A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYh97-0000000AyzT-2ZqA;
	Wed, 02 Dec 2026 10:01:05 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYh95-0000000AyxD-3UKb
	for linux-phy@bombadil.infradead.org;
	Wed, 02 Dec 2026 10:01:03 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=ZllkyOWKCyYhQpElM8yhNhKnRAGexcUoyxNMmbmGUCM=; b=SgfzxaVTSY54TQsWLxqww5qiTt
	wXQhUAGIO8o1vl1QmaVK+dZYn2fK4zXwk+LZCp5gIKcysAGHjWtsK8ZYHQiM6oclA2KUSjQ6rLxQu
	C85RQGJsqG/hQMZ34pW98u5pc7CVHeIGEx6efa5xJzLIR809sTnnGXRbrHHo86d/ClQZ5mik0ptlQ
	NbmckA8WdpqjwjVq2+cRsbO4nl3U7yJHkdsEulWLtM4pdoUe+xUkrzTcGik+V0tbyF6tsiCvjGqQY
	CZ7PNihEGv/ThJYhhdFvVlDTYXf3w76w80rJM4LtTTbI4EUY3xHwheMIxbmU/rNQ8BZlOHVxIMrVu
	YcwaB6yg==;
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYh92-0000000C7XV-35Ky
	for linux-phy@lists.infradead.org;
	Wed, 02 Dec 2026 10:01:02 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p9Cs018889
	for <linux-phy@lists.infradead.org>; Wed, 2 Dec 2026 10:00:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZllkyOWKCyYhQpElM8yhNhKnRAGexcUoyxNMmbmGUCM=; b=AhTD+9FD7SjNvFln
	tsZ6jR3dokCloYNCqb1wy4OKdTfEL2Ptsc4poaBsGv4Fz4iM8b+oANZ2jP88/2wJ
	6IAuPPRCQBpV6idAZqOR2/XOcWTCuwfhvQmmCUTRvkJChcrAkjJb5uVipw6EpVw7
	GmwzLh4ikR2Np4HKSyhq3gH+PqHB4g/xReEmMIKyIIq69bPP71X2bCbG6g5pzU7U
	T0CpmYPBRO5sTfjjvKkBfV0WjnjOQNukP+51X004XyCW7B8YoTN4nlwLmTvTf2f0
	8JNdj6EerH59Ac0cLxt3o+qLiAihaYKl6tHLNUWpN2bmsfTBYbJnf+hD+CHDVXV9
	P57qAQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k0ax2h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 02 Dec 2026 10:00:58 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55db3f05536so127905971cf.3
        for <linux-phy@lists.infradead.org>; Wed, 02 Dec 2026 02:00:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205658; x=1796810458; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZllkyOWKCyYhQpElM8yhNhKnRAGexcUoyxNMmbmGUCM=;
        b=WkkAZK5HXJcRIVp2iLzSzbj2vw5x2xD1Y+v5xiRdjxyk4TOBBWSZEvVIDBCoSEhBZE
         2SMKwCLqLrr+E4rliKMEPx3ZQZuy2CPyoVRwJABmpXvvh45Ov6j31yIo8ENv7XWKdzvX
         db9ECz+3q3BT7ssQ6HLh8kzu6ZTrRszXkz4ldELHrg2rynWYcfX2mAhrQ1kFqQ9TRrHe
         YHiREPvvCx78Lr2Z4hkFCoSjuHOhv83djtLAU2MbpQ1eoqGAId0ylhdNZEO0/naOrRO+
         kowpOvhyrnwjSOqtcRkwqs/r0Z1gmHo84cT4/90REgqIYby8WNWqSpATwxOjaKGv1hk2
         lxdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205658; x=1796810458;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZllkyOWKCyYhQpElM8yhNhKnRAGexcUoyxNMmbmGUCM=;
        b=zr75TNmCgpmCbPQr0i2mUqLzef8cU1fne8TyTdCEmLFDfIRkfk8QoT208rfqNIFh9h
         ugxqpNKN+wxA0M0jUo0r88G4+vb56322C41LyGyfBzAK5c21tRRC2pNyX8AqfHdOblGw
         QajQDtslUqbE+At9ktfoljx2iEJ7xbwyNXAJUNA5fRK/UlfAnE8Wc5EdcYEuAHis8PS/
         yiiYNDKPYyqOQUSKvdt1P+vN2PVuHf5d9BDbpkRbICU5X6uyF//YTE1Wp/4l56zhJJZD
         vNHAQZYRGmaM6iWlNiKD3VR4MxmFRnGcKeTEnl5tnfv33OltmpiUI8qUtcFiuLpSFVoM
         xIAg==
X-Gm-Message-State: APuU4Z/nSTuHJLUrL6Qmbq2fm3RlYexUJ09JY1gHZH0VIbeuvwZTNe+O
	TErLRzxwsvpnrL9butNDsX1CvuSj743i6v4+zp2AV4N1ZFPr48BLiJU31iRYTWu85AGX5QLW2YK
	XY7y/5GJXzZlQ7Wyqn+CNtc3EZ1VG9oOPtfgwjUp2k+TZPWLu2nYbeM5czIUoKqL4v6pB
X-Gm-Gg: AZFdTZfH7I4VPKpV+jgagvC4nX6IyZGi0qO1n3x18g/L4nEUUcSQZyyeJ2soIuDmsZw
	3Pj7H/8ixUO2QlxioqkOEplfmvQ/xTzbRwZ75qou//wVo4UDXfc0FPyLiNE7r8pm0SObUsaAICo
	0tkWqAXC5FXIRvJzSmPAQhcVjbk2BGBSoZj/DuZE1GfWXg7yrH6GN/WWAylCDjtyNdJW0RnodsR
	VESYWktcTiVkevhPLw4SEKsmG0rfaUCE/sDzxSe7TMbjK0vL1RjNuN3hMhpcSFNyx4xu5kf6lhl
	Xywozc8vCVZ1U6bB8cZ3izzhpgzTF9EAlgTVNBaXYHD6e+EDTfMpzNS4ZribZq/mQrzaNoX12oX
	xSaTm234TpXWqiyLTLjwfCZNkTnY4Z9GSHpMdigHv6mEq6vEQ2o5XeXRf3oT/bMhmp9rwfAQKTy
	Q3O6hI2EDQgje5UnWh/t483Q9omfliFB8xCY/BqgJpRg==
X-Received: by 2002:a05:622a:1f89:b0:55b:8a74:cfc4 with SMTP id d75a77b69052e-55d76b5e88cmr698199751cf.76.1796205658232;
        Wed, 02 Dec 2026 02:00:58 -0800 (PST)
X-Received: by 2002:a05:622a:1f89:b0:55b:8a74:cfc4 with SMTP id d75a77b69052e-55d76b5e88cmr698199231cf.76.1796205657636;
        Wed, 02 Dec 2026 02:00:57 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a0f5d7sm347274266d6.37.2026.12.02.02.00.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:00:57 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 17:59:39 +0800
Subject: [PATCH v8 07/23] media: qcom: camss: Add PM clock definitions for
 SM8750
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261202-add-support-for-camss-on-sm8750-v8-7-a07210023c55@oss.qualcomm.com>
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
To: Bryan O'Donoghue <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>
Cc: linux-phy@lists.infradead.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796205591; l=1035;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=oA5Bz2G+ir7WnE5jUFAf06YCARFuUjSFArGC8yoDOeo=;
 b=P7JZbPpnoNmUv/pjAvfccpkop1EQYONzwMrRke8svz73JdcG6oGZjodsVRzVlHX/qA+LumCMt
 cG2m3ZKxaOIB6ZHpJupzxJ10qh3ZUhru/3HxSDsoXJPPTX/5lSosaCB
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX6Ib/YEroiWOc
 EpzII1QnywuQkjcq1LJgVNoKiooQWL5GStFcUnjP0k948CMN+4lXr2D2v3Kyz57rNSLLHNvSWUl
 uoD9DnWxLoQWIigaBEgQQlbMOzxRpH7sksgMtN3ZGOwwBrIv6vcfJRJqUZznullOFDWlXUlY7Dt
 V33XYnSTTBYdvugvg9FJ8D1UJS8aoGNCHwZnrAcQbRd/UC2Bs6AIXjYYuCiT2MWNctXctmB8Ao7
 TinetuXsnZOtG4bbACyMWeTJMuoNMrOvFqoVPZXSTG/y11pOhxsSYr5OkFmB8N3b4gWbNzAVoeB
 qw96wCg/LE6VALQi5XLP3kSS+YVvCv2/fRoH91xnK8kSD0Fvg9pAmHPrznHbJT4pR03WiRNb+kQ
 3rXxklpk4Qr3Q1YjB6/GzZ5V9kKBys9G4PTEo/s0yKeK0d94rw6HL8tmRKVBq1MR5fD33rg8CKp
 T3pFYDAkZbeQEz/TlGw==
X-Proofpoint-GUID: a7KRp6YF43hnp3TjnA7v7ytn4akSKUHo
X-Proofpoint-ORIG-GUID: a7KRp6YF43hnp3TjnA7v7ytn4akSKUHo
X-Authority-Analysis: v=2.4 cv=I+Tw19gg c=1 sm=1 tr=0 ts=6b0fec5a cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=nHBY7SwiCRnozFZ71QIA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX++c2zTqGWYvz
 5hCDBL9l7UCi3TOY/6GfiFkFb6rse4sGQqibAaW2N3A3gNQ5lKJ6qHt49PgZ5Sot0+oLrTPhTgg
 qiDGatlCgTnLEDk6I+X6e825E/VjTN4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020039
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_100101_036022_F53A308B 
X-CRM114-Status: GOOD (  13.35  )
X-Spam-Score: -0.9 (/)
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>

Add cpas_fast_ahb, cpas_ahb and gcc_axi_hf to the PM clock list for
SM8750. The CAMSS core enables them through the shared PM clock helper
when the device is probed.

Signed-off-by: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/media/platform/qcom/camss/camss.c b/drivers/media/platform/qcom/camss/camss.c
index b0a1ff5ec1f913a5af447855633e5dd46a39de9c..18a20a80e4261ed94ef0ca452e657dfbf50d3f5d 100644
--- a/drivers/media/platform/qcom/camss/camss.c
+++ b/drivers/media/platform/qcom/camss/camss.c
@@ -6420,6 +6420,7 @@ static const struct camss_resources sm8650_resources = {
 static const struct camss_resources sm8750_resources = {
 	.version = CAMSS_8750,
 	.pd_name = "top",
+	.pm_clks = { "cpas_fast_ahb", "cpas_ahb", "gcc_axi_hf" },
 	.icc_res = icc_res_sm8750,
 	.icc_path_num = ARRAY_SIZE(icc_res_sm8750),
 	.csiphy_num = 6,

-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy

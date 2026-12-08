Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C742D606A32F
	for <linux-phy@archiver.kernel.org>; Tue,  8 Dec 2026 03:46:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DgpUS4dg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iE+9InSB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HDOjPaAy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=93tbm/X3ebhulkNRiTtv3uaRNinllE4jqfk9BomP5As=; b=DgpUS4dgIW75yLUDIyd5kmNZff
	GK6qAY+K2z02mDpR25UWIq4maIMVikwbYP9LfQT2vHxl82fXn4sMXbzNjGFBbiV0x2Uf5Oe5NjphB
	5GcoV4Dmp48sbADAvIaRIkSjPhSI9qyESW2MBIyGQHF7OGaLlUynlsDcn4obC9yMq9TF2M65P5nms
	1iTqle0xwczgoT2VW77UYDNxEWtb8dsPxiv24Fq8viLLESqd/VJ5qeiVSfm8HVmSMDoAi0jro1P/j
	3XaUhKtCXK+yORIZbFfOLXMmKL1u0Kg/+4J8NjzO3QrPNQG0XMSPBnfh8LLVE2ElUHJcT6LEuvb/r
	SlMzGo+w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xamA9-000000086vM-2JAr;
	Tue, 08 Dec 2026 03:46:45 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xamA7-000000086tw-0tPd
	for linux-phy@lists.infradead.org;
	Tue, 08 Dec 2026 03:46:44 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDQfA864284
	for <linux-phy@lists.infradead.org>; Tue, 8 Dec 2026 03:46:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	j4ajQrNuRtMe1q4oBz7qh11RmOtFk1K3xKfcYAJvrmk=; b=iE+9InSBgnYGBxkk
	1C03tFfu/cxICVbz+0Rud0GotHH5IZHWIhgiNLZ18hk4iqBKhFRZH9iYFMvKhkAX
	3txFa6Pqs/zYLriBIpmd+FMvC+0+2T3tblJQvXbMTzhbjb/x1z89yo+p9t4Ss7kJ
	XHEQ80Nky3J3345liY1/KxVQc+R5aoWq66pjIXXaQFySyXzJMCrfyCmxLJEb8kCb
	X+lsobkWJ+EzpJFycdQexoUQg0A7oUKlT9ybo87/gy20YeBlJGp//r4zlRIf6gQk
	mXKxksl6Sr44PYqcoq4mM7m09X1G6a74XyLBFgLS4YmOeYFzm/FBvHNcCO9hW6AA
	I77CEA==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdw0ebe0e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Tue, 08 Dec 2026 03:46:42 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f033dc37cfso40429465ad.0
        for <linux-phy@lists.infradead.org>; Mon, 07 Dec 2026 19:46:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796701602; x=1797306402; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j4ajQrNuRtMe1q4oBz7qh11RmOtFk1K3xKfcYAJvrmk=;
        b=HDOjPaAyL9W+0marJN4KgZNl8F3wFpfO48YAMBa7HiyopDugaOqymrg3Ok0gsNa5Nx
         OtSBZ/KIISxU++MFbWmtUrTvVwxYQzMmiCbY2gVgBBzebmUmWAZ9/vZelTESZksiWTn3
         Sq7CcRMYVV7ruXcCWoZfhlX4J0gRsbVUEtjeMlTf/0JAjJsEYnE0z+/hxtJ2gS+kH/wk
         KresJqhBPE4biq0/Vl8l1dDtAjemPbz5s7RM2w+Q9vnC2EHtfWcq+1HGz7ly9xXCZfv7
         2RsStvYYD1oYPB40zj3S+bNKZf6rUB3efQNIYoJXr8GoJaMcMVHxiFJwgIalPxNrIVyT
         X/Cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701602; x=1797306402;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j4ajQrNuRtMe1q4oBz7qh11RmOtFk1K3xKfcYAJvrmk=;
        b=s1IbYyFa8HZETdaPVegFlxgE+BeXBllgpxqRXami1yQgX12qgw+k5wIdcWq+HthHZo
         G1MWO3nLjTMJrCjRH/cwN7AA9qdBB+C1N0ucMes2PR4XJ5MQ9cAsOYT27E2WWoYvymgv
         VGiuovzlUsgoMoKD/8D4D3kiMU/WH+mKZ77FKIixRvwwkCeMbiRO/UlLaekZXqWPfCxM
         0e4vUeVM4WsDgtPAEuwxYWSS2MvjQSOv589oUcoBN+rgl6hiF5GjWPxOLs8x5fqpRF6e
         85HtLiKDKEOMrQP9kwf86jBdD96w5Rj1cTV161F9xdr2WITadZi+tvRKRIwKHPPmvIef
         GJsQ==
X-Forwarded-Encrypted: i=1; AL+hErH/FeS+1XY28SiIn2UFGE3gYTIAMHHeaNJGL5JUQ9iwBRDtwRvpggr1N12U8HE+Dp3eJN5GvaK25O4=@lists.infradead.org
X-Gm-Message-State: AB4q+uEvyENl2MqxFiiuYFRPi0y00SFqX1LZmZcVC1zCy4QNQMjVjWyh
	YCjIo96hntmJvdlyD1KXX6MVfN/Q8zy5LqvtiDDIPYYiKAAXjsvPPOD1FlrLQoOEmUQR32HLvou
	3zn55/t8sokczB4LYod4zKnV5cnqRi78pl+0+IypI9JSQFX/1uuBCVL2dXEhb3kxLA0JZ
X-Gm-Gg: AZFdTZeFjJ/SPq8dfTknRD6Cqpqvoioh2o7AMqIKvApreJ2ab7B6QTuSFZRSj6pCdwt
	Ffmn/D0+4zu0l5vebp76fU3XtQqaLL+ku7wokzPHxiIDjMfk4VhAcql4pxnQBuCcf3PgxDJ5Txv
	cJlN8dBMUqup39pYOYMUAlawXRxyXj6PDAATqbqfWdUh4alyJngB7FIa3AGKbFL51UgglMEJxAo
	B3FIfRiTwZUgnunDcunuvHhglwYGCzbMHS/0+gmA+doaRRKVPm+Gt/21LDXYmDxP9R/wmNQb7ga
	21nLHU48TItBHoqITDu653OGfpMLOGMpCBggNEzBF7KCJbAdsCFJB/hcvsaLR3l8M+BiMFgZo9N
	9PRB67rLinFNKTuLLQrACPtgS9pR3D8L31wv34B9ZrpBE2e0sFSNBYnxAeCxLpJsOt8MzDtK2dS
	yAxg9A
X-Received: by 2002:a17:902:e84b:b0:2ef:e20f:3eeb with SMTP id d9443c01a7336-2f1ba16c1b4mr143592805ad.20.1796701601943;
        Mon, 07 Dec 2026 19:46:41 -0800 (PST)
X-Received: by 2002:a17:902:e84b:b0:2ef:e20f:3eeb with SMTP id d9443c01a7336-2f1ba16c1b4mr143592535ad.20.1796701601485;
        Mon, 07 Dec 2026 19:46:41 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b793f321sm58800275ad.46.2026.12.07.19.46.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:46:41 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 09:15:55 +0530
Subject: [PATCH v2 4/9] clk: qcom: gcc-shikra: Register set_hwmode_dev
 callback for USB, PCIe GDSCs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261208-usb-pcie-gdsc-suspend-v2-4-9d9ef2e48434@oss.qualcomm.com>
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-pci@vger.kernel.org,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        Ulf Hansson <ulfh@kernel.org>
X-Mailer: b4 0.14.2
X-Proofpoint-ORIG-GUID: mvlGb3KFfZ659eU1sq_tvNeqr5aRdcRb
X-Authority-Analysis: v=2.4 cv=GOSdgeNK c=1 sm=1 tr=0 ts=6b177da2 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=zroWNzDgHOBiqxzc7EQA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAxNCBTYWx0ZWRfX2jfbXVwg55XR
 0FEBzCSTTU3npj98/HfvhjUx+3EL58glvoCY20OcakSNaYHNAUs69cdsPY6W6aZqBg+HMBoiWJL
 R5rhCE5sig2dRO1ZG6n3tYdyrJ366SdUfYQIH9dwH6mhii8U4Z3rzpzA5RNanP+KcQRDM4L+cgU
 LEUV2l+hoR+bd7Oa46aekxAzDoKmvrzF5Bn1Ua9vpzKY92yh41By2g3V1Mo3vhcZz79SQS1XZnl
 FEmyxT0jzg3WUj3TT8yYEq8Ejcp+Clk1vGzBsM9YAp1fHWdAVXlue7CQ9hiw0yhz3mQzqskez9G
 QWNhd3bIBCQrmywyDWc5YCYWl3ZI/3xfQWpaayylQBVZxRTyQecWA4iJGkvQmo7qYQHNmqZVYe+
 Sz7T8wYa1MlYYVObc8bUTYOenEXMR49QcfnHWYDIHIY8z3LaHbPGyFb78zpidm7Bb6hstvtxrgY
 /qTpFkgqtQKHrC0ktDg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAxNCBTYWx0ZWRfX8lqhNntdMXzN
 l1YYsvZAPGz/mRsdOj9G3EQoWk5PBMuhV+b1OB/Q0C5Rs0Phljsey98gDMTynfjQh56ScDEo9Ph
 kUHO439XDNHzDbJuurXEKZnkk2TVtVA=
X-Proofpoint-GUID: mvlGb3KFfZ659eU1sq_tvNeqr5aRdcRb
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 bulkscore=0 suspectscore=0 adultscore=0 phishscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080014
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_194643_271302_D6B0437B 
X-CRM114-Status: GOOD (  12.74  )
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Register gdsc_set_hw_stay_on as set_hwmode_dev callback for USB & PCIe
GDSCs to allow the USB & PCIe consumer drivers to keep the GDSC ON based on
the requirement in USB host mode and PCIe non-D3 cold usecases.

Reviewed-by: Taniya Das <taniya.das@oss.qualcomm.com>
Reviewed-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
---
 drivers/clk/qcom/gcc-shikra.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/clk/qcom/gcc-shikra.c b/drivers/clk/qcom/gcc-shikra.c
index 5f717b0c9c3957cf6a1f3affdd0291c868fd02ad..4a58dd107b60402bf25e2a6057e13e66c1659d15 100644
--- a/drivers/clk/qcom/gcc-shikra.c
+++ b/drivers/clk/qcom/gcc-shikra.c
@@ -4056,6 +4056,7 @@ static struct gdsc gcc_pcie_gdsc = {
 	.clk_dis_wait_val = 0xf,
 	.pd = {
 		.name = "gcc_pcie_gdsc",
+		.set_hwmode_dev = gdsc_set_hw_stay_on,
 	},
 	.pwrsts = PWRSTS_OFF_ON,
 	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
@@ -4068,6 +4069,7 @@ static struct gdsc gcc_usb20_gdsc = {
 	.clk_dis_wait_val = 0xf,
 	.pd = {
 		.name = "gcc_usb20_gdsc",
+		.set_hwmode_dev = gdsc_set_hw_stay_on,
 	},
 	.pwrsts = PWRSTS_RET_ON,
 	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
@@ -4080,6 +4082,7 @@ static struct gdsc gcc_usb30_prim_gdsc = {
 	.clk_dis_wait_val = 0x2,
 	.pd = {
 		.name = "gcc_usb30_prim_gdsc",
+		.set_hwmode_dev = gdsc_set_hw_stay_on,
 	},
 	.pwrsts = PWRSTS_RET_ON,
 	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,

-- 
2.56.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy

Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7B66606A31D
	for <linux-phy@archiver.kernel.org>; Tue,  8 Dec 2026 03:46:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JKNwPmRy;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZqTk6VeU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RBtxVS2V
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UGTJyV7QrK5rYUdla5S4+xp1ejOt5EmZ7cIr4B9x7Gw=; b=JKNwPmRyi9V1woEcLLJKw5C6sv
	YnopebEeqHjzVdE3DqO50H12fl07nsUnWQB57oxMouFExcY2ALf1Zua+ZpZZyaowFozheNFgnxe8Z
	5NQNuhqRkOkU2rS4pv9R74GggHOxnlHLQArwH4QxNFco68Xg0xREVVX2RHHwkQxdOA/gwiCSpO0Wd
	B8T+iriS5KlxcBiAwnjLkjujRMUOyY/8qcqbgehBuxIzfIX7C2ojwuco/Ct0oY/tfbA7MfX77ZyeT
	3clqrfmjtY8BhRtPcwPn0ZkGFQlGfa3YRHYO/j/Q0P8MC5hyuS478n8UfjlGrJ9p9d2mBKOslG66a
	LIz20f8w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xamAK-0000000870a-2YHG;
	Tue, 08 Dec 2026 03:46:56 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xamAE-000000086yl-38dq
	for linux-phy@lists.infradead.org;
	Tue, 08 Dec 2026 03:46:55 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDWWv345164
	for <linux-phy@lists.infradead.org>; Tue, 8 Dec 2026 03:46:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UiGOsUmkxj5xuRK3AsV/ucEzDn7WD/r1Kn7VSVBPzVo=; b=ZqTk6VeU3+hIia0I
	ro4hxrhBQUGQiFZU2GGTFY04D+S2O/Y2PwcJ3nl0CXIRjwfCEeu3dh2cbZvUmBVD
	XiGol0jjQnxO9qL9gLRlLip1b/j9ZPvMYfMLa5TgNg7LVS1oNN/yjsSmgME35FP/
	dDxfkYFQyzWJRtKDE8/1XYrIfd+SWNnMCMSeon2WDPJ0QCkMBjqtk6K3Vp4KAVqN
	IXrs17rZteoTEeosvpR5sJ6hO4NoK2unlumsohRIIUW791mS3PcU9HaseCP/cXT+
	bZ0VwUo4c6VDQioYs7gqpPabTm2D5H6zrpQ5VKXzphjs6M9taEn47qF/7rMqDVFf
	EdXYbQ==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduf43s4r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Tue, 08 Dec 2026 03:46:50 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f398eed127so28266805ad.1
        for <linux-phy@lists.infradead.org>; Mon, 07 Dec 2026 19:46:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796701610; x=1797306410; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UiGOsUmkxj5xuRK3AsV/ucEzDn7WD/r1Kn7VSVBPzVo=;
        b=RBtxVS2Vnepryn09bw4GQf3bRQMhgcw4JDnUXgQN4Qvhu7AQ+UqKJCG9IEsy/8Lung
         05OkTPjccrqEMqxovz5RB4MRL6QMRnbH1WhfRyyGiJrZMOVrI1LeIsOskGgrS3aO4EQh
         qk1wv7LWGCXPCdnmmf9U7DCjvT3Edlx8m1W2CRajru2bPZHbuw4VNZ0qxaGV5Is1vrut
         Tce17O9gamEdlmNqe7eX0XY9U2tFHz7kzRPvL5YqD3AC9qdV6G5rsnImRBaTgFRDCCCT
         BuZbB/SbqYFnuGSPcxqa7GrcD3iseeBopCNvIp81uKTGdu1iz9fhhkEVHJ9JDsXLeULK
         7iHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701610; x=1797306410;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UiGOsUmkxj5xuRK3AsV/ucEzDn7WD/r1Kn7VSVBPzVo=;
        b=eKLvOfJY7tYmqkHCyb9xRXnyve8Dld4agj0q1FK+PaypL3xxjIf+SP0wZFaSrASxmS
         51vgJ8YbmnZzzY/5crk++4Pwou674IHhodINJnv4IcjYqdGgLqq51rbHJYhHn1k5rDx2
         6bAZsJglaxsQcrdJd/BT9AkQPLUyPl3ln7u1RJrtbaLY5dr2go8ed+qz3XGohh7cp+so
         fjdymNEFAt2LqmZ/56RITclpoBdrdr2KmrHpt7/qjXje4qELbprO6SAWh1nC/ylRBGtR
         Sabc9nLjCPjEd8qpTXngxFY8ww23n6huFVxIImFFArnfyYjKSJCR1aQKIInsp17seoFR
         SsMQ==
X-Forwarded-Encrypted: i=1; AL+hErG2qQQDvs+Lfe5yo/Z5/nHIm/ml1mJMkEIL5vuHDstlbdBdB8JR5520jh7/CUkov+eL1NLvAkcJ5DM=@lists.infradead.org
X-Gm-Message-State: AB4q+uFto2ePylDD/vrrutL8RQXJR4HkSfvCwt+KuQ9/vCtInKFLlbJF
	f+ufMCgRO/b6qRPVgg9KWDPzqlJhlG8BVQJSDW5k/pmTG6Rikc8Dc3sVfqxf8AEldEfTajUyz4E
	nF3bcxNkFVk2Tr06GX6PSN72vdHfuiXVUL8eVBEDbLSrewhsJk7aSnGB66/v9igT3/fHz
X-Gm-Gg: AZFdTZdc0ITXL4YkKgea4d9eXkCHEObz4WFh+9/BQumR5V48inBgw/HbnbJJSbO1VxK
	THPs0sTp814982edljqcHAFKvc7O949ynpZA7nFmUOJ5XJGbovOYW68l8hOgYU4rMwxdjimVSey
	L3+Cb3dMGd+16qE91XhmGu0PmSM/gNLz/E9/AHQxBXqw02b15g5aCQmuzGFxn7JvRN/k2OHNVAh
	LsA1ssMfG8Wk856YPQoWn8WzyErtf3pmXQcFekHVuoXOtR4dttAY7zAyZ6+fmwtajOIWLiMS8On
	Zz1m91GVdkPKEU3XANCO00lh6gMXGBnxmTfvM1Kw0LEOmfSHmmEtOCr1Pg/SFsTp2cc0x5Oy/u5
	pKmw/HRogFUpIBov50rFkOYdmsH7zZRDzxA1XKkvYwHLvT1hXM+/XDvmLS6aLtlL8jnY0PvYZq0
	X1ul6i
X-Received: by 2002:a17:902:e847:b0:2ed:352d:c619 with SMTP id d9443c01a7336-2f1ba1f1085mr155254125ad.46.1796701609651;
        Mon, 07 Dec 2026 19:46:49 -0800 (PST)
X-Received: by 2002:a17:902:e847:b0:2ed:352d:c619 with SMTP id d9443c01a7336-2f1ba1f1085mr155253785ad.46.1796701609220;
        Mon, 07 Dec 2026 19:46:49 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b793f321sm58800275ad.46.2026.12.07.19.46.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:46:48 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 09:15:56 +0530
Subject: [PATCH v2 5/9] clk: qcom: negcc-nord: Register set_hwmode_dev
 callback for USB GDSCs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261208-usb-pcie-gdsc-suspend-v2-5-9d9ef2e48434@oss.qualcomm.com>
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
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-ORIG-GUID: i58E9H_cpnCxP-apOlevHEovrfFXEE57
X-Proofpoint-GUID: i58E9H_cpnCxP-apOlevHEovrfFXEE57
X-Authority-Analysis: v=2.4 cv=dJszC+Zb c=1 sm=1 tr=0 ts=6b177daa cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=32r6SAiQXB6oHuvut_cA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAxNCBTYWx0ZWRfX3mRBQAX1+SFf
 5g0RpJ8PBEdJ/GCMYY70UGC9I8JWWrfI2piGkrvrSssbRtBtYhhHZ0amOa7K3KZct76Oo2ae4qf
 +VG9V2m+UONmTKAZct5HOFacgR9aC6U=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAxNCBTYWx0ZWRfX1FITjCMreY4+
 d8FMXaG/Gs/4jyTB7Mb9wX8pIVSN5/avyGanoNbXbnYSM0iI//4Yow5/If74A+J8EhsYmm/tE0E
 wCe226umyqQYwzeJnL6DRkCU5LSCE/WtojWIW/9QAFG/wGpMhyo4IzuyVsoGAON5Tn+hr+n8naE
 RXVRKm3RGxUc1li9Rl0Exqkzg0UbxEaBhhBJnGS0uxK/f5ISklbQDdLZxX0y4utllEYfHJLhH21
 ARWfqEuCPGY6StMeN6FhZ5PhBVqFhbzY551+TcW8iQHb0gmFjjPMvRsdGH9co1nnqHDQYC+GdQB
 WZcPAKwR+3prDzN/7WGuE0EHSqbWZf9pFqMKYq2vAPPSYcWdXODEKF+oEmvSMl48cKspdyuZYuO
 m7hJphmIQjN9rac8xzBD1xlkWvPOPddenrGFi6SQz0pAWZvNkg6VIwgox+PihRCDxHnmR227EkZ
 YBchSBWzQUMXg+GHVhw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 adultscore=0 suspectscore=0 spamscore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080014
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_194650_800770_9B47F92A 
X-CRM114-Status: GOOD (  12.05  )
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

From: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>

Register gdsc_set_hw_stay_on as set_hwmode_dev callback for USB GDSCs to
allow the USB consumer drivers to keep the GDSC ON based on the
requirement in USB host mode.

Signed-off-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
---
 drivers/clk/qcom/negcc-nord.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/clk/qcom/negcc-nord.c b/drivers/clk/qcom/negcc-nord.c
index 0e33737475d98f1c37853a5e234831d03dd50aec..78b5f551d61d7f8a5d363adb1f364135ffe1b3bf 100644
--- a/drivers/clk/qcom/negcc-nord.c
+++ b/drivers/clk/qcom/negcc-nord.c
@@ -1711,6 +1711,7 @@ static struct gdsc ne_gcc_usb20_prim_gdsc = {
 	.clk_dis_wait_val = 0xf,
 	.pd = {
 		.name = "ne_gcc_usb20_prim_gdsc",
+		.set_hwmode_dev = gdsc_set_hw_stay_on,
 	},
 	.pwrsts = PWRSTS_OFF_ON,
 	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
@@ -1723,6 +1724,7 @@ static struct gdsc ne_gcc_usb31_prim_gdsc = {
 	.clk_dis_wait_val = 0xf,
 	.pd = {
 		.name = "ne_gcc_usb31_prim_gdsc",
+		.set_hwmode_dev = gdsc_set_hw_stay_on,
 	},
 	.pwrsts = PWRSTS_OFF_ON,
 	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
@@ -1735,6 +1737,7 @@ static struct gdsc ne_gcc_usb31_sec_gdsc = {
 	.clk_dis_wait_val = 0xf,
 	.pd = {
 		.name = "ne_gcc_usb31_sec_gdsc",
+		.set_hwmode_dev = gdsc_set_hw_stay_on,
 	},
 	.pwrsts = PWRSTS_OFF_ON,
 	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
@@ -1747,6 +1750,7 @@ static struct gdsc ne_gcc_usb3_phy_gdsc = {
 	.clk_dis_wait_val = 0x2,
 	.pd = {
 		.name = "ne_gcc_usb3_phy_gdsc",
+		.set_hwmode_dev = gdsc_set_hw_stay_on,
 	},
 	.pwrsts = PWRSTS_OFF_ON,
 	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
@@ -1759,6 +1763,7 @@ static struct gdsc ne_gcc_usb3_sec_phy_gdsc = {
 	.clk_dis_wait_val = 0x2,
 	.pd = {
 		.name = "ne_gcc_usb3_sec_phy_gdsc",
+		.set_hwmode_dev = gdsc_set_hw_stay_on,
 	},
 	.pwrsts = PWRSTS_OFF_ON,
 	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,

-- 
2.56.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy

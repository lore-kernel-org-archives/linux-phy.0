Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDD96606A31D
	for <linux-phy@archiver.kernel.org>; Mon,  7 Dec 2026 19:57:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=t+HW9BJq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MxTayE69;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M/ilpuWc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=P8P/gacYKRvdcFpYtG9bG8eb9imROyfUbTgxyDGmcyw=; b=t+HW9BJq+O9N+s5KGDKXL3ucxF
	X1M8+2y9nUqJMPrhgjMxDCC/m+FiolDK2IA7tg4QoJskWqwfkOM+D3LcpenkILXrAvuogDO4Wxu8f
	4fBklJJGuq0co8+Hd8cxMKp6rTxZrgCeT0c4iBgEk7ssHt0xMTeCJswgRvP33qe6LXO/IU0MuWuXe
	pkgB4rdRfsRNsjIB6hbTmvUDy9yQvzy0l4NJ5taGyZOcQsuFo3os9SSh7EIOztsQo5N2Ybxut5fHP
	M9OI935ZC7pHWrBzu7v0SrCmpHOGPxvltiLRLkGf7u/p/LMURsEU99qLDtbLQS42RGoC9UBd7mYwa
	BuqSd7TQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaeqA-000000078FV-2R7O;
	Mon, 07 Dec 2026 19:57:38 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaeq5-000000078Dr-3N9S
	for linux-phy@lists.infradead.org;
	Mon, 07 Dec 2026 19:57:37 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JVapq1195530
	for <linux-phy@lists.infradead.org>; Mon, 7 Dec 2026 19:57:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Hti6xsBNkh5ok5QKRUHOgvDlv6Wv5eBttakPJeY2V2o=; b=MxTayE69LFfj/5jP
	r8YyTRYo+Cr9TW13G52V6KVeWQ+F7K4IaNLl4rOtyN1G0Ojq7mkScabNARmEVd+i
	xdGo9GMHACr+GEsP/v/8GJs1UAjKa6eodl7V99/RGV6xd1zm6KI9J3XWDXAta8zY
	d1s4/l8ntP+wS1NOiJDXuuM9wuqbmhMNDl31+HVCUP6GTKMxoRl8GTpBYB0X9l8P
	0prjoBZ+zq9M+4awrnnrLLiYVQO8B82DD1mXkYGe4Lf6mqq4duvQGv9hxWEn4Mf2
	ugCc9g7tuNvbO1EGMfg7vZjjx87XuiWmhAGr2Kdw+L3vXBwttcZhJ4+nSf6WMM0b
	69L/AA==
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqt2ma1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Mon, 07 Dec 2026 19:57:32 +0000 (GMT)
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-84c4dce8182so4325934a34.2
        for <linux-phy@lists.infradead.org>; Mon, 07 Dec 2026 11:57:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796673452; x=1797278252; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Hti6xsBNkh5ok5QKRUHOgvDlv6Wv5eBttakPJeY2V2o=;
        b=M/ilpuWc4Uz2POMKeWpjY2rjUPgbFp7/ASySDU8uiFVyODkEtv3yAcTldA+W/uKjFs
         XfsxABDUx+KtY7JjTuNBnzK1WzgB6Vnh4Lh9uTbA9bKgq2MQMeciXMSenecxxnVS/gd4
         wqfCK+BAwvodoWCU32PC9UWdV1PZ3SJSscriMvecRuz+X7BBUNxLxJR3Sbv+oIk0Lx8y
         0+UjmQhmtgQgvKhgKrw533uPv3jv4XiiMkSO9CD54qQs7jQkgxfi4t3bd6Bp//4PqI3P
         hKCe0JZehexIuB27SyZg93SZAjSNoGJqLutYZbUIF5b/6m0n9LCcXi5mE+4wmUotjKep
         P3NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796673452; x=1797278252;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hti6xsBNkh5ok5QKRUHOgvDlv6Wv5eBttakPJeY2V2o=;
        b=A7WS9pEC8bBsZ3cl8Ub1ypFCh9xvqZ61gGSvuVd+m/XQHrG22jtIeUdbx1UNI+wbAH
         ImhrHitX4fC24WaZTfpMsr6xp87POA7aGKFo5/nDR1l1v2Pjkgdb6FfaMoDHmHF+hrpv
         1dPOKTNnll2RFvKVcVYGiMMc+f2m+nb82t0Uq2jMBjh+79mQdvMM8wP1JcoGK+jsM2ZG
         +cZZVdy+1OyS7JJvgvws3e7UdrrMV7Q4PdrflOAmVP5DT3DPeo48JSMrNq7Te0dlJPW8
         NV5VqPNMWHwRNb1bnnTjYMlkZ9AePKweVSDwzpXZVajnlBtzY5ppLszUh7+MRdFPbKRX
         43tA==
X-Forwarded-Encrypted: i=1; AL+hErEcPRZqStI5G+Rpmgnxp41BGOjhMHK24yvdjemmPXp9mjSCnwKx7/vEwvSAOwKvmmMYo60OicOCX4A=@lists.infradead.org
X-Gm-Message-State: APuU4Z8iaiLNuQ10X5BSG3y4fe0aXnQX72SGr0xPUDrhGrgYTVyNHNAF
	IRKMiiP1wgjLQUHKAtbkEHByEw7to14IOKDTjWPCLhBJxBZ5Eewm+p/QCyreL1j9jn2+DFAwHnC
	RxvsFbIOd5k6Zl+/i+tBe3HH90Dgoos8F3XtctCvJcs7r64h4T9XO4DGYwb5DSa5gyhIa
X-Gm-Gg: AZFdTZc+NpRwMEUDW8geYv4XnAyyUVY/dYqNrR4uf7h3qKj/PkZhoIyjmQvlmlYZBUB
	uksHaHxNkU2HX9twgHFO78KnbWSh2Do6xgMcPq3rzt9t4NhWRDjet6Uw5goXXiMVAK5TRR4eCU5
	5v4aYGyiTpnvv8/CFEZTyq8WJBr4rYcr7F3PdHNrf0LeO29D7uFXTx0TSVwskJ+k91QtwZBn5qJ
	dj+Os5UG0Z+Xk6ddzV0nXrI6W8+J7r4d19yCAXThtYCvZW8YLCiglI26dNShRkiys/5qTCUaqMe
	PEH/L9wnaVGs1KgfPrGJC7KTHiKc598pfDiQO36H0wXqE0ld69YpXK/YNDtXXBkspsCBjghsrW/
	1VYDuUV63IJRNMIbL/Ro0lBR8fDUjcqt0qx+9Km8AxMQj/2W0rMIUQ0xUVucvjw/koIJ89w==
X-Received: by 2002:a05:6830:25c2:b0:862:ca2e:918e with SMTP id 46e09a7af769-863f891029emr10481586a34.1.1796673452048;
        Mon, 07 Dec 2026 11:57:32 -0800 (PST)
X-Received: by 2002:a05:6830:25c2:b0:862:ca2e:918e with SMTP id 46e09a7af769-863f891029emr10481558a34.1.1796673451467;
        Mon, 07 Dec 2026 11:57:31 -0800 (PST)
Received: from [172.17.0.1] ([104.57.184.186])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81fad14sm11444535a34.9.2026.12.07.11.57.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:57:31 -0800 (PST)
From: Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 13:57:26 -0600
Subject: [PATCH v2 1/2] phy: qcom: edp: split power-on sequencing by PHY
 version
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261207-glymur-edp-phy-v2-1-8248f71f56d2@oss.qualcomm.com>
References: <20261207-glymur-edp-phy-v2-0-8248f71f56d2@oss.qualcomm.com>
In-Reply-To: <20261207-glymur-edp-phy-v2-0-8248f71f56d2@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Christian Cortner <ccortner@gmail.com>,
        Burke Cates <burke.cates@gmail.com>,
        Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=10765;
 i=bjorn.andersson@oss.qualcomm.com; h=from:subject:message-id;
 bh=JH3M0zTjXa00i4YilW+T7O6L5H2VrWvOBaGNPOJvNkY=;
 b=owEBgwJ8/ZANAwAKAQsfOT8Nma3FAcsmYgBrFw+plzZLiQsp1lvKYZQJCeN5eB6642L35RjUd
 LQMP6MZw3aJAkkEAAEKADMWIQQF3gPMXzXqTwlm1SULHzk/DZmtxQUCaxcPqRUcYW5kZXJzc29u
 QGtlcm5lbC5vcmcACgkQCx85Pw2ZrcUzTg//VvQYZkhd4Qesbft+pfrYyriJcJ2vnfxW0QnsW1Y
 gvzRpfzHRZIFTj3YzYR9zWlvTagsyRI2TamHnH87iUgetT84aFwBKNAIEFGNqSYPUYBRgUO0WER
 jht0Ul+CUa+hOP03c1mqdTU6QKk2NFdcR10iWw9l3a3hqjRBQDq0vDsyOF6J72dE7WjkIoDNkwu
 sgxk5YER+1VEwZ+SXePn8VGZFCCtz1knlnuMwlk/Xw5OzNMRuMKg8GMs0bj/8UnLrEy3MMFLR4d
 WI2fBZV/QJw/E9r9b6YtEIMFtuMJjQOSX/wZRtx97zcMQ7aa4V37qdy0dkpfbJovBQS9SJ0lW62
 FndnrtvWFlhZaHweDQxQ0PHnz9WuRR9gN+oWyUPP+RAXhIU4arG0J6v3lF2o53kMaZCa0XTd+18
 j1DHvqKPG9b6sw2jnKUDYHdojAhDB/KDO+MWkx7wOvbbUHl8I60/gGLqlpQ3yfyrf0nO+BS06hh
 aa9l9X4Mnolwip1SmpBGarOXnoyMLlwOqD/6lGAxA+mmW5dXFFe2UmudywSKsvzzi5NNYZzz5NJ
 jI3A1/L+OA/91lcQNU7uEfwurbiciN+Z0HOZcWygEeoEjZefxieFAs7bVqKBWo8Lf56J3zrGn4M
 RjLqSBUsGayq2Wa3xgAS0HX47GbbbGf1rWMxx9w5M898=
X-Developer-Key: i=bjorn.andersson@oss.qualcomm.com; a=openpgp;
 fpr=05DE03CC5F35EA4F0966D5250B1F393F0D99ADC5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2OSBTYWx0ZWRfX4LyGLdO7bhUd
 BUsS9RNbyJx4njvAtyW4dwBLOHJUI3d0bKdnVzYvwBIqo+zjhgojYPtJFRfAux7GALKd69TYf6y
 t8c7+0236PJWdF6LcsoZsO37XoQAbpA=
X-Proofpoint-GUID: SWzZkhrGlo7j6yK48MqHI62BV96nP97u
X-Proofpoint-ORIG-GUID: SWzZkhrGlo7j6yK48MqHI62BV96nP97u
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2OSBTYWx0ZWRfX1SiCXEyYsO1g
 HciCsHZlfaw6KLJR+3HmKhyBP9+ywnrS/QOS92Cd+JXXwIaMWdSyX5Yd1rWyZ6b/jjefG2+CJ0l
 QqTjXzAPbDFBhVAsRy/ApH72h3cRA6GMT5krgs5D0S+lYsK+hXjNlaGQTxCV15NJGJCaMthVGFG
 DQYYaydVn/m7hhAYkoAywqUJpUoP4/eHzl7YPRPP5YKz8JJYnJ0GNw+iB7UTcKV1tdu/eXkxxO3
 pxCgMmP2ED3mU35EOhoTw5rJzDoYeWsS/+/tSzdH9yv5WIHRiP1hLI1rn4hlxwkwV7tn9b0M0a/
 bP5hPGjE+4hpeb/QVlLXHZJRhT8QNSJyjLdIyBdMgq7nDZDoGv5DcvFEboAoEcSeTtqwShswqBt
 vW0z+w7IfT7C80bRPxRT7yHX64KAJK/prJdXyu0wiWrsGpSxndArfdTwu6j6KKzSmoZgszH21R9
 JXjY/OMTNc7VOAcksMg==
X-Authority-Analysis: v=2.4 cv=OdoNnRTY c=1 sm=1 tr=0 ts=6b170fac cx=c_pps
 a=7uPEO8VhqeOX8vTJ3z8K6Q==:117 a=DaeiM5VmU20ml6RIjrOvYw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=Dq9sv3uMWgnwB1ACyxoA:9 a=QEXdDO2ut3YA:10
 a=EXS-LbY8YePsIyqnH6vw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1011
 spamscore=0 priorityscore=1501 bulkscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070069
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_115733_970848_2FCF2AFC 
X-CRM114-Status: GOOD (  16.50  )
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

The eDP PHY power-on sequence has grown version-specific differences,
but qcom_edp_phy_power_on() still contains the sequence as one shared
flow. This makes it difficult to add newer PHY programming without
interleaving it with the v4/v6 sequence.

Split the power-on sequence into version callbacks for the parts that
differ between PHY revisions:

  - pre-power-on preparation
  - TX programming before PLL enable
  - rate/PCS programming
  - lane programming after PLL enable
  - final status polling

Keep the existing v4/v6 sequence as the v46 implementation, and wire v8
to the same callbacks for now. This keeps the programming unchanged
while making the next patch a v8-only programming update.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-edp.c | 175 +++++++++++++++++++++++++-----------
 1 file changed, 125 insertions(+), 50 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-edp.c b/drivers/phy/qualcomm/phy-qcom-edp.c
index 5e773843d6e6..69a17e7d1083 100644
--- a/drivers/phy/qualcomm/phy-qcom-edp.c
+++ b/drivers/phy/qualcomm/phy-qcom-edp.c
@@ -48,13 +48,10 @@
 /* LANE_TXn registers */
 #define TXn_CLKBUF_ENABLE                       0x0000
 #define TXn_TX_EMP_POST1_LVL                    0x0004
-
 #define TXn_TX_DRV_LVL                          0x0014
 #define TXn_TX_DRV_LVL_OFFSET                   0x0018
 #define TXn_RESET_TSYNC_EN                      0x001c
-#define TXn_LDO_CONFIG                          0x0084
 #define TXn_TX_BAND                             0x0028
-
 #define TXn_RES_CODE_LANE_OFFSET_TX0            0x0044
 #define TXn_RES_CODE_LANE_OFFSET_TX1            0x0048
 
@@ -64,6 +61,7 @@
 #define TXn_LANE_MODE_1                         0x0064
 
 #define TXn_TRAN_DRVR_EMP_EN                    0x0078
+#define TXn_LDO_CONFIG                          0x0084
 
 struct qcom_edp_swing_pre_emph_cfg {
 	const u8 (*swing_hbr_rbr)[4][4];
@@ -82,6 +80,12 @@ struct phy_ver_ops {
 	int (*com_configure_pll)(const struct qcom_edp *edp);
 	int (*com_configure_ssc)(const struct qcom_edp *edp);
 	int (*com_ldo_config)(const struct qcom_edp *edp);
+	int (*prepare_power_on)(const struct qcom_edp *edp);
+	int (*configure_tx_pre_pll)(const struct qcom_edp *edp);
+	int (*configure_rate_pcs)(const struct qcom_edp *edp,
+				  unsigned long *pixel_freq);
+	void (*configure_lanes_after_pll)(const struct qcom_edp *edp);
+	int (*finish_power_on)(const struct qcom_edp *edp);
 };
 
 struct qcom_edp_phy_cfg {
@@ -117,6 +121,13 @@ struct qcom_edp {
 	bool is_edp;
 };
 
+static int qcom_edp_prepare_power_on_v46(const struct qcom_edp *edp);
+static int qcom_edp_configure_tx_pre_pll_v46(const struct qcom_edp *edp);
+static int qcom_edp_configure_rate_pcs_v46(const struct qcom_edp *edp,
+					   unsigned long *pixel_freq);
+static void qcom_edp_configure_lanes_after_pll_v46(const struct qcom_edp *edp);
+static int qcom_edp_finish_power_on_v46(const struct qcom_edp *edp);
+
 static const u8 dp_swing_hbr_rbr[4][4] = {
 	{ 0x07, 0x0f, 0x16, 0x1f },
 	{ 0x11, 0x1e, 0x1f, 0xff },
@@ -653,6 +664,11 @@ static const struct phy_ver_ops qcom_edp_phy_ops_v3 = {
 	.com_configure_pll	= qcom_edp_com_configure_pll_v4,
 	.com_configure_ssc	= qcom_edp_com_configure_ssc_v4,
 	.com_ldo_config		= qcom_edp_ldo_config_v3,
+	.prepare_power_on	= qcom_edp_prepare_power_on_v46,
+	.configure_tx_pre_pll	= qcom_edp_configure_tx_pre_pll_v46,
+	.configure_rate_pcs	= qcom_edp_configure_rate_pcs_v46,
+	.configure_lanes_after_pll = qcom_edp_configure_lanes_after_pll_v46,
+	.finish_power_on	= qcom_edp_finish_power_on_v46,
 };
 
 static const struct phy_ver_ops qcom_edp_phy_ops_v4 = {
@@ -663,6 +679,11 @@ static const struct phy_ver_ops qcom_edp_phy_ops_v4 = {
 	.com_configure_pll	= qcom_edp_com_configure_pll_v4,
 	.com_configure_ssc	= qcom_edp_com_configure_ssc_v4,
 	.com_ldo_config		= qcom_edp_ldo_config_v4,
+	.prepare_power_on	= qcom_edp_prepare_power_on_v46,
+	.configure_tx_pre_pll	= qcom_edp_configure_tx_pre_pll_v46,
+	.configure_rate_pcs	= qcom_edp_configure_rate_pcs_v46,
+	.configure_lanes_after_pll = qcom_edp_configure_lanes_after_pll_v46,
+	.finish_power_on	= qcom_edp_finish_power_on_v46,
 };
 
 static const struct qcom_edp_phy_cfg sa8775p_dp_phy_cfg = {
@@ -898,6 +919,11 @@ static const struct phy_ver_ops qcom_edp_phy_ops_v6 = {
 	.com_configure_pll	= qcom_edp_com_configure_pll_v6,
 	.com_configure_ssc	= qcom_edp_com_configure_ssc_v6,
 	.com_ldo_config		= qcom_edp_ldo_config_v6,
+	.prepare_power_on	= qcom_edp_prepare_power_on_v46,
+	.configure_tx_pre_pll	= qcom_edp_configure_tx_pre_pll_v46,
+	.configure_rate_pcs	= qcom_edp_configure_rate_pcs_v46,
+	.configure_lanes_after_pll = qcom_edp_configure_lanes_after_pll_v46,
+	.finish_power_on	= qcom_edp_finish_power_on_v46,
 };
 
 static struct qcom_edp_phy_cfg x1e80100_phy_cfg = {
@@ -1079,6 +1105,11 @@ static const struct phy_ver_ops qcom_edp_phy_ops_v8 = {
 	.com_configure_pll	= qcom_edp_com_configure_pll_v8,
 	.com_configure_ssc	= qcom_edp_com_configure_ssc_v8,
 	.com_ldo_config		= qcom_edp_ldo_config_v6,
+	.prepare_power_on	= qcom_edp_prepare_power_on_v46,
+	.configure_tx_pre_pll	= qcom_edp_configure_tx_pre_pll_v46,
+	.configure_rate_pcs	= qcom_edp_configure_rate_pcs_v46,
+	.configure_lanes_after_pll = qcom_edp_configure_lanes_after_pll_v46,
+	.finish_power_on	= qcom_edp_finish_power_on_v46,
 };
 
 static struct qcom_edp_phy_cfg glymur_phy_cfg = {
@@ -1089,81 +1120,49 @@ static struct qcom_edp_phy_cfg glymur_phy_cfg = {
 	.ver_ops = &qcom_edp_phy_ops_v8,
 };
 
-static int qcom_edp_phy_power_on(struct phy *phy)
+static int qcom_edp_prepare_power_on_v46(const struct qcom_edp *edp)
 {
-	const struct qcom_edp *edp = phy_get_drvdata(phy);
-	u32 bias0_en, drvr0_en, bias1_en, drvr1_en;
-	unsigned long pixel_freq;
-	int ret;
-	u32 val;
-	u8 cfg1;
-
-	ret = edp->cfg->ver_ops->com_power_on(edp);
-	if (ret)
-		return ret;
-
-	ret = edp->cfg->ver_ops->com_ldo_config(edp);
-	if (ret)
-		return ret;
-
-	writel(0x00, edp->tx0 + TXn_LANE_MODE_1);
-	writel(0x00, edp->tx1 + TXn_LANE_MODE_1);
-
-	if (edp->dp_opts.ssc) {
-		ret = qcom_edp_configure_ssc(edp);
-		if (ret)
-			return ret;
-	}
-
-	ret = qcom_edp_configure_pll(edp);
-	if (ret)
-		return ret;
+	return 0;
+}
 
-	/* TX Lane configuration */
+static int qcom_edp_configure_tx_pre_pll_v46(const struct qcom_edp *edp)
+{
 	writel(0x05, edp->edp + DP_PHY_TX0_TX1_LANE_CTL);
 	writel(0x05, edp->edp + DP_PHY_TX2_TX3_LANE_CTL);
 
-	/* TX-0 register configuration */
 	writel(0x03, edp->tx0 + TXn_TRANSCEIVER_BIAS_EN);
 	writel(0x0f, edp->tx0 + TXn_CLKBUF_ENABLE);
 	writel(0x03, edp->tx0 + TXn_RESET_TSYNC_EN);
 	writel(0x01, edp->tx0 + TXn_TRAN_DRVR_EMP_EN);
 	writel(0x04, edp->tx0 + TXn_TX_BAND);
 
-	/* TX-1 register configuration */
 	writel(0x03, edp->tx1 + TXn_TRANSCEIVER_BIAS_EN);
 	writel(0x0f, edp->tx1 + TXn_CLKBUF_ENABLE);
 	writel(0x03, edp->tx1 + TXn_RESET_TSYNC_EN);
 	writel(0x01, edp->tx1 + TXn_TRAN_DRVR_EMP_EN);
 	writel(0x04, edp->tx1 + TXn_TX_BAND);
 
-	ret = qcom_edp_set_vco_div(edp, &pixel_freq);
-	if (ret)
-		return ret;
-
-	writel(0x01, edp->edp + DP_PHY_CFG);
-	writel(0x05, edp->edp + DP_PHY_CFG);
-	writel(0x01, edp->edp + DP_PHY_CFG);
-	writel(0x09, edp->edp + DP_PHY_CFG);
+	return 0;
+}
 
-	ret = edp->cfg->ver_ops->com_resetsm_cntrl(edp);
-	if (ret)
-		return ret;
+static void qcom_edp_configure_lanes_after_pll_v46(const struct qcom_edp *edp)
+{
+	u32 bias0_en, drvr0_en, bias1_en, drvr1_en;
+	u8 cfg1;
 
-	writel(0x19, edp->edp + DP_PHY_CFG);
 	writel(0x1f, edp->tx0 + TXn_HIGHZ_DRVR_EN);
 	writel(0x04, edp->tx0 + TXn_HIGHZ_DRVR_EN);
 	writel(0x00, edp->tx0 + TXn_TX_POL_INV);
 	writel(0x1f, edp->tx1 + TXn_HIGHZ_DRVR_EN);
 	writel(0x04, edp->tx1 + TXn_HIGHZ_DRVR_EN);
 	writel(0x00, edp->tx1 + TXn_TX_POL_INV);
+
 	writel(0x10, edp->tx0 + TXn_TX_DRV_LVL_OFFSET);
 	writel(0x10, edp->tx1 + TXn_TX_DRV_LVL_OFFSET);
 	writel(0x11, edp->tx0 + TXn_RES_CODE_LANE_OFFSET_TX0);
 	writel(0x11, edp->tx0 + TXn_RES_CODE_LANE_OFFSET_TX1);
 	writel(0x11, edp->tx1 + TXn_RES_CODE_LANE_OFFSET_TX0);
 	writel(0x11, edp->tx1 + TXn_RES_CODE_LANE_OFFSET_TX1);
-
 	writel(0x10, edp->tx0 + TXn_TX_EMP_POST1_LVL);
 	writel(0x10, edp->tx1 + TXn_TX_EMP_POST1_LVL);
 	writel(0x1f, edp->tx0 + TXn_TX_DRV_LVL);
@@ -1194,14 +1193,90 @@ static int qcom_edp_phy_power_on(struct phy *phy)
 	writel(drvr1_en, edp->tx1 + TXn_HIGHZ_DRVR_EN);
 	writel(bias1_en, edp->tx1 + TXn_TRANSCEIVER_BIAS_EN);
 	writel(cfg1, edp->edp + DP_PHY_CFG_1);
+}
+
+static int qcom_edp_configure_rate_pcs_v46(const struct qcom_edp *edp,
+					   unsigned long *pixel_freq)
+{
+	return qcom_edp_set_vco_div(edp, pixel_freq);
+}
+
+static int qcom_edp_start_pll(const struct qcom_edp *edp)
+{
+	int ret;
+
+	writel(0x01, edp->edp + DP_PHY_CFG);
+	writel(0x05, edp->edp + DP_PHY_CFG);
+	writel(0x01, edp->edp + DP_PHY_CFG);
+	writel(0x09, edp->edp + DP_PHY_CFG);
+
+	ret = edp->cfg->ver_ops->com_resetsm_cntrl(edp);
+	if (ret)
+		return ret;
+
+	writel(0x19, edp->edp + DP_PHY_CFG);
+
+	return 0;
+}
+
+static int qcom_edp_finish_power_on_v46(const struct qcom_edp *edp)
+{
+	u32 val;
 
 	writel(0x18, edp->edp + DP_PHY_CFG);
 	usleep_range(100, 1000);
-
 	writel(0x19, edp->edp + DP_PHY_CFG);
 
-	ret = readl_poll_timeout(edp->edp + DP_PHY_STATUS,
-				 val, val & BIT(1), 500, 10000);
+	return readl_poll_timeout(edp->edp + DP_PHY_STATUS, val, val & BIT(1),
+				  500, 10000);
+}
+
+static int qcom_edp_phy_power_on(struct phy *phy)
+{
+	const struct qcom_edp *edp = phy_get_drvdata(phy);
+	unsigned long pixel_freq;
+	int ret;
+
+	ret = edp->cfg->ver_ops->com_power_on(edp);
+	if (ret)
+		return ret;
+
+	ret = edp->cfg->ver_ops->prepare_power_on(edp);
+	if (ret)
+		return ret;
+
+	ret = edp->cfg->ver_ops->com_ldo_config(edp);
+	if (ret)
+		return ret;
+
+	writel(0x00, edp->tx0 + TXn_LANE_MODE_1);
+	writel(0x00, edp->tx1 + TXn_LANE_MODE_1);
+
+	if (edp->dp_opts.ssc) {
+		ret = qcom_edp_configure_ssc(edp);
+		if (ret)
+			return ret;
+	}
+
+	ret = qcom_edp_configure_pll(edp);
+	if (ret)
+		return ret;
+
+	ret = edp->cfg->ver_ops->configure_tx_pre_pll(edp);
+	if (ret)
+		return ret;
+
+	ret = edp->cfg->ver_ops->configure_rate_pcs(edp, &pixel_freq);
+	if (ret)
+		return ret;
+
+	ret = qcom_edp_start_pll(edp);
+	if (ret)
+		return ret;
+
+	edp->cfg->ver_ops->configure_lanes_after_pll(edp);
+
+	ret = edp->cfg->ver_ops->finish_power_on(edp);
 	if (ret)
 		return ret;
 

-- 
2.56.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy

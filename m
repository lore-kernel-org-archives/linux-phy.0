Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E62E606A32D
	for <linux-phy@archiver.kernel.org>; Tue,  8 Dec 2026 03:47:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uQPE8UDF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U1Q3q7jy;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KxpYjbXm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=P9U8TJA4Gv5LG3/+xmwJWtK9u7BezfR8dNXoeWiDyaQ=; b=uQPE8UDFAlfH0h5NYxx+ySDrkX
	WbPBvj+0T2sAg8h2JlkIvYnlubXuGnai6k+MP4XKvDOBjlQjQw8Vqg7iie8rG2BMp+rxxIAQAlb/N
	Sdtm7S5THu9SOtgKz02wB0ZLghOMmwvxrwKE4101icg+aWCP/Nvkgax7fxD8haOGr/LhpiP9Mowfn
	7MBIUphmC8W2XoFwGxNL7Pb2U7fr0GJfEoxRUSf+WkFeB9VoEgPhMDuZC0SHjJo52dguuxesO2UWV
	9CHzFuQdsVPkKKbF12lMBDhqLbCUZxqWUOzUYiMvhPTww4x2Y/lhwwXGn6gcqHxbpMPLIzW6mSaFF
	uIpmr9KA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xamAY-0000000875O-3G1p;
	Tue, 08 Dec 2026 03:47:10 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xamAV-0000000873u-4189
	for linux-phy@lists.infradead.org;
	Tue, 08 Dec 2026 03:47:09 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDbP62547890
	for <linux-phy@lists.infradead.org>; Tue, 8 Dec 2026 03:47:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FFy/2cZYNKBXnypCYQPq6UiRKF87uk/dgnZY2clzo58=; b=U1Q3q7jyhaPvq4b9
	vwtE5HHyeNvG0oVceMHCQrxvZoUP2mj16VvRYyqLh0/eXleQVICjU5LHsagjurdJ
	WpseOcs5NvNXJAvi9E+J8gEkeS3boklfC10m+W2gv22+H7l2zeWnbILi1bmPVk71
	aiyprpXldyFnPCM5jCmn/9UHbhEIwRYIJiylwu2C+mKKgRAn68OryWc8YhmHuYhc
	IEVWfrczr4NIJ7H8ezOPkdqp5fchczrnmrpcT8jN6YWpBkFIhIwiCCwSSQKC17FP
	XMF0DsW9Gbg3cLuEL7tlFaIeQTPiyEk45EVKpRwx7avRqCzChmEJdWXPwxbAAHr1
	qFHPLg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je2j39qh6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Tue, 08 Dec 2026 03:47:06 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f17b9759d2so54700895ad.3
        for <linux-phy@lists.infradead.org>; Mon, 07 Dec 2026 19:47:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796701626; x=1797306426; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FFy/2cZYNKBXnypCYQPq6UiRKF87uk/dgnZY2clzo58=;
        b=KxpYjbXm+7UUX5laOhJxskn432lJ8HNltiGGGIJHWb0eY3Z92foKiG1DXE/KOik3Ch
         aG/40QVpDyERibP58FTd7cBa+MHlgqU921ZwNDfgKC9xHJY3Bbyeq3O7Qtye2hasmWTp
         QZTi1QE7ldrKBdK7rrx6HFKT25qkfodFRr/LBe72beYbogClnEjk5Zs7CFRJhCnj5LHF
         t0sXeZodsEh8yq+cbQ/QXbQUwKZSo08gRMknEHNcHh9+CmcVDR2QOwuZCxNaX9yXF3Nn
         YaN7UKxL5PFIL4/L3eQH4/vOJKNX1mNYZ4xRWSzQG5NtNw25LzGVYwaMhVH0ZaYjhWn8
         2XEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701626; x=1797306426;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FFy/2cZYNKBXnypCYQPq6UiRKF87uk/dgnZY2clzo58=;
        b=qGd4jdZjpaDyitZhBDLVxOljH9hy9zzHdN/WR/y1AHGcGaBUFSFqqgC83+HzcGpEho
         wlqItz+FTmoArVIMASlpkOphP2tmtJnUT5Sbv9XTXPdaQ+8/CYkfnY6v88tcpZ3qnOqc
         2avUqV//nh901iSChl83uYJTb7PPKGGPMM6T6qN2DgjB8xiDgj2Kej/doJGM0kgZJS5Y
         aZWJTY7g1ojczGKp+OKE2yOpBBX3IcxSP0GBFMRUUdiSgLemgIa8/slQr3WKL4je3v9X
         H/tDo4wZJZu7XBFmc1n2qI/WsYIhAx8XajRcWSTewstd6G+v9h2UoJJioYYnBGgoojdd
         8Ycw==
X-Forwarded-Encrypted: i=1; AL+hErGH68QJlxbUhBH3mcDp8IevFZC9LurMu5iBXlYLi/x/+jwKXG3fGBhL1J7ej7r6HcSWpKohpNQsKQk=@lists.infradead.org
X-Gm-Message-State: AB4q+uEU+p4m5SlmBV6I10Mp4+PfWokbjt+lGmNl2NyBG2C3L32ADklc
	bS3+Heo4PBHvygWEY4B4dkyTq98z9gBVUvno8VIoRayDjfJn4uSVmD/uqwBbHNLDQHrub/1wDqf
	Q42BvN6xrcYvoU8mjSeiJbBBdVwHkd+l4zgz6ixh8pwmJNVprwZ5zC7a8yhsF9aA1EcOD
X-Gm-Gg: AZFdTZeoH8H/xUxw1HtYBH/jdR45ZvwlO1pMWm/fX9zaG8vn4TBqMIHpyPWSeOs9vrz
	1vpFlH5X9u+4TgAV0jZZJJkiW0rYAjyRq3P//V512SUgLWnC7Piw4Jv0SkaJJ9odWcL/dv6htJY
	mgXCe53FejHfdKgusAyloRmjMvsaW2V45AVHIaj7U0frI19X6xRXDXotVfAyrfEI2Y02raNygM0
	bo19B9Ym4L6tJxVhURxm/ZyJ6pFTNR9sTSMgKd2TPwjFM4TJS12RYimWXt9m3LAE3IeUOykPeQ/
	mhGZGlYaWQfZ/jKJ5YEIpzaFdUElcKsFfulBfCSi9ZdWJPHaseAhdRKIxih3EQu5v9DcNoC+MGO
	qJl9BIwHEaFpVUyFpDhTKHxzBioc/+C1kwXQov0OYc/0UwuvavwhaUaAK/bvzGVPdqkQa5ywAFP
	yIMjSX
X-Received: by 2002:a17:903:468e:b0:2ed:a96:8a03 with SMTP id d9443c01a7336-2f1ba226089mr113521215ad.55.1796701625551;
        Mon, 07 Dec 2026 19:47:05 -0800 (PST)
X-Received: by 2002:a17:903:468e:b0:2ed:a96:8a03 with SMTP id d9443c01a7336-2f1ba226089mr113520885ad.55.1796701625062;
        Mon, 07 Dec 2026 19:47:05 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b793f321sm58800275ad.46.2026.12.07.19.46.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:47:04 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 09:15:58 +0530
Subject: [PATCH v2 7/9] phy: qcom: combo: Keep the PHY GDSC ON during host
 bus suspend
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261208-usb-pcie-gdsc-suspend-v2-7-9d9ef2e48434@oss.qualcomm.com>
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
        Prashanth K <prashanth.k@oss.qualcomm.com>,
        Ulf Hansson <ulfh@kernel.org>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAxNCBTYWx0ZWRfXw+WPBz28oz17
 AFBBT9ThOy2XG5P0vq2EzXXsZzXeI0x6bI5WWnDfCWd+NNOtjWakxu4FqhXvaTxWoIEG1OLk/KO
 ttkU3s99YcfOsHw2A4QEm9cZaO95WxCwTqLXH0jLso00dqjilvLQ5pekTQ8TDFCvHIUFurovcBy
 DEEOZlwy+n3M5PKchO/ha1iHLsGZ12VHcLRzGI00pm03SWDDQBCMyxH0CbA6bjqIPFrXhmVPsN5
 z+ax6ifoHoYjJKG52tTsDivW44YTVHcojTW2n/IzjDGgz4SptshhDpu/WfSeGC0Wpl3tU+MsE4P
 coQy82XTHK957ynhAF12gjdNg0iiKDBeHgUfdhGNrSjbJp0yx9fuSXL9kBz4QPNzHrVM+3/exeM
 8w54M40Cu297rHSx6GJ+YXocwjfCWE/73RT++RqxgjjgrQdFKqp21lvvYq4bUoZ24p4gck173gR
 n5hAyJK9zdTDmgsaSTQ==
X-Authority-Analysis: v=2.4 cv=JdspPkKV c=1 sm=1 tr=0 ts=6b177dba cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=-5rFW9DF29b7OOe1maEA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: kZsv2OFWnnYBdTn4Axb09Xn6gjvsznq2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAxNCBTYWx0ZWRfX1VsgEnfjK3gD
 HavSlYhm9QRNvJlIxmSzT122nFdrFAk1iXwhG2EBa1/AHvtPGtAXy8vOSIJKLMHvvT8NnAarixB
 zfco4XmqmEZbPXy3T1hJB6+jCZqa5ZY=
X-Proofpoint-GUID: kZsv2OFWnnYBdTn4Axb09Xn6gjvsznq2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 adultscore=0 malwarescore=0 impostorscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080014
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_194708_182393_742FA309 
X-CRM114-Status: GOOD (  15.85  )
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

From: Prashanth K <prashanth.k@oss.qualcomm.com>

Keep the PHY GDSC ON while the PHY is runtime suspended in host mode,
so that PHY can resume without losing PHY state.  Allow it to turn off
when init_count is zero, or when set_hwmode_dev() isn't supported.
This allows PHY to consume lesser power when nothing is connected.

Signed-off-by: Prashanth K <prashanth.k@oss.qualcomm.com>
Reviewed-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index c560accce5ed637594c25e82b52b5541bd68a542..cdba749c0649aff7ba19782dd359eb0b646632b6 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -16,6 +16,7 @@
 #include <linux/of_graph.h>
 #include <linux/phy/phy.h>
 #include <linux/platform_device.h>
+#include <linux/pm_domain.h>
 #include <linux/regulator/consumer.h>
 #include <linux/reset.h>
 #include <linux/slab.h>
@@ -2592,6 +2593,9 @@ struct qmp_phy_cfg {
 	unsigned int pcs_usb_offset;
 
 	bool invert_cc_polarity;
+
+	/* true, if GDSC must stay enabled while this PHY is in use across suspend */
+	bool toggle_gdsc;
 };
 
 struct qmp_combo {
@@ -3432,6 +3436,7 @@ static const struct qmp_phy_cfg glymur_usb3dpphy_cfg = {
 	.num_resets		= ARRAY_SIZE(msm8996_usb3phy_reset_l),
 	.vreg_list		= qmp_phy_vreg_refgen,
 	.num_vregs		= ARRAY_SIZE(qmp_phy_vreg_refgen),
+	.toggle_gdsc		= true,
 };
 
 static const struct qmp_phy_cfg nord_usb3dpphy_cfg = {
@@ -4723,16 +4728,25 @@ static void qmp_combo_disable_autonomous_mode(struct qmp_combo *qmp)
 static int __maybe_unused qmp_combo_runtime_suspend(struct device *dev)
 {
 	struct qmp_combo *qmp = dev_get_drvdata(dev);
+	const struct qmp_phy_cfg *cfg = qmp->cfg;
 
 	dev_vdbg(dev, "Suspending QMP phy, mode:%d\n", qmp->phy_mode);
 
 	guard(mutex)(&qmp->phy_mutex);
+	dev_pm_genpd_set_hwmode(dev, false);
 
 	if (!qmp->init_count) {
 		dev_vdbg(dev, "PHY not initialized, bailing out\n");
 		return 0;
 	}
 
+	/*
+	 * Keep the PHY GDSC ON during suspend, so that phy can resume
+	 * without losing its state after host mode bus suspend.
+	 */
+	if (cfg->toggle_gdsc)
+		dev_pm_genpd_set_hwmode(dev, true);
+
 	qmp_combo_enable_autonomous_mode(qmp);
 
 	clk_disable_unprepare(qmp->pipe_clk);

-- 
2.56.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy

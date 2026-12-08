Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B696606A32D
	for <linux-phy@archiver.kernel.org>; Tue,  8 Dec 2026 03:47:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Xv8BsgOU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l/3dd9mN;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TawFE5Ch
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GQAXVcSohb6yaPqDfeHyKLkEVeKDL9a4sGWmdk2URec=; b=Xv8BsgOUWiWplSj9pqdaUeuWdL
	dFsdkeaLhEdnlFvJbvkDkC6v7QtapOqvIxj8gWaubKd1bga4qBDGRuS6UqEjAUOP11fF0/UHHkVqn
	T7B+CwSgTQuBA/hbt0fBxdz+DWEIxYuGleXf0dpxuc6Kf/ZSa+jA9EHB6L/nWzPQG1TtnMYQEY8lx
	eLgf9mgLbfZPIRTYCkE36dzmb/rCDVjDuS5VXeSpTZ19zOySNrbZQvd7DtTS9FxqPGVoKYQ4K1i6u
	QX4dJsR3FWggY35wLux78bP+SHhSXdUgrNZxGcSrUARk1leRErzU86s8gc9WiKVmQIf0I6P324lSA
	XSAMDZKw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xamAf-0000000877p-3aoo;
	Tue, 08 Dec 2026 03:47:17 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xamAd-0000000876V-3ZPE
	for linux-phy@lists.infradead.org;
	Tue, 08 Dec 2026 03:47:17 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDkec2548187
	for <linux-phy@lists.infradead.org>; Tue, 8 Dec 2026 03:47:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mduwqQXpQj3hq5XtQrtsqo1b8IdjaouPRgvdZB2plhk=; b=l/3dd9mNMv0WA/tI
	CnQPfZ1+ecj+5GmIC7Hy6sNMhX0lZqj/M6+EGoo0ovsjHuhzgVJMT+oLiZjA7Vg0
	7ZWZChM8SzJDYqad8VUvDkIu/UtaZFBFl+tkyKYU5qfMs6yElQaEnvVXiQKtWPol
	Mkzlj0JwYM0RBejPZ+kOhzLlOs0PpTOy1NsjNN8O5K15KqgHRyAX13aEkKqAbOWA
	ONjq393qWl16q4CComwFhgI2/SoUK2Uf8JC0vYxMhvdNv3D4KV8JIArS5w7yIe0h
	qADfbqYci7AOsfHGfQsVBlLfXdXgrrWXcHXJHXLbPKnqsW5w7ISF+ZrVpiBk+8pA
	qO3jcg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je2j39qj2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Tue, 08 Dec 2026 03:47:14 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2efe8f2bdc0so34999095ad.0
        for <linux-phy@lists.infradead.org>; Mon, 07 Dec 2026 19:47:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796701634; x=1797306434; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mduwqQXpQj3hq5XtQrtsqo1b8IdjaouPRgvdZB2plhk=;
        b=TawFE5ChQz10tIAheLke6CpvQewgGIwZfsfjTLwBuvcB6TS1t7/nbnhjcfqyo3rOOV
         5Fm+gmqIQr3UIZRJoLw7jE5pY9ohPi+L907Ob3+GV6FcK5gpP6FKbQ+RWvn/fGiMyB3k
         IhG0VWH/FUSmAHU4dKC1fGNKLyHEF4Ifx4+t9kvCI8Ns3De0+K4USXwljLXrLwh//Aoa
         u2ZlWNvI/7Cq4xaRbQ4+1+AdNcGyjtw0ANRjoaghuTx4Ll7+sEwxzgEPJr4oLK7zZaDb
         HZl//IsLTFomCOjoRF2nQhnQObINERO4X29WrPTbnjqBmYSOrdV67TjhiLpTVL4+c0xd
         cZ8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701634; x=1797306434;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mduwqQXpQj3hq5XtQrtsqo1b8IdjaouPRgvdZB2plhk=;
        b=TdRIk6PVRbQ8udbDg6cnbw214kkIbdj2dWkRdc/O2htr10Vl5Sm41PCHBtXLXBnpcq
         gD16JdoCv26GS9v1tO4Qc5BQW4Q5nx+0e8+yrM93UKjFB7P/wAJ/sVYSTarrS1rwhj3w
         nH0oDhSucbSl5giYlNGn7XIe5x71ZqejGf7ufy5a2OUQh5XyK247J72rEcuDr9Pf7877
         4v0RJEv6vjZDlTSJEtyjGiUIVfyqL3JXLnKKhqGKSEq3NwqkVLhvSaEAoeIToI2m2gb4
         YK076/+usHYAPRtdwzVUOKAOijDoxbGxPy3SoX87dilieNYHl5+NQ3RsMHK8Lukw/l1y
         4Uag==
X-Forwarded-Encrypted: i=1; AL+hErE6ae9noq4IsNMsToQseZDAN8WfPdJax/WPSXJCsjiCc70ofjXY6p295Q2b+xl3/kKVNJHCtMe6Jrs=@lists.infradead.org
X-Gm-Message-State: AB4q+uFN+8fH7ILf+o5fAbrRzEEBZ8lkl6AN91eQImCPkaXb8ar7jsxa
	0GpbvB5H2/lbnH1w/3S6kLLUacMDfd2EYZgU43LDwauspLQOD5+TFcuDcmG/cOgPBsJBQQod9ho
	J43FmVXeizfJTq0KfMDjSILArejal+RKyAJ8gvaqHSsvQJFcOJg9mH7oD88UBWzM/TRn9
X-Gm-Gg: AZFdTZcOojquAmkD97LvuQGnwYdSy5tzPrA0KPQULt+W+fh2/xh5dOWEL3F+K7Ch/wk
	yVlVbuIN7Z3pHFgWBpym/RPFCvRjTuNTDzgAlve/CqqjwoXEoepZZ8Mxi190Wrkt0m8ifERLjRz
	RHY+/ZBcoVWAjz2TtowlSMS9FXnadI5HnCsa9vvWFSGXPCRMg7DRkpHYftrfvGve6vu2YobCzz8
	9PQhO+UtH/IV+eqdHBLi2W7uBgaYZaNhuETucydafx1VKbKvDbFTFsuZ/kA06QuWsmHB3kzcv+1
	TDvivafnfYmAtGkZcHYqg4zwuWq6FK0AVxbYtyDuO9uI6LL1WGcPpULy0WhNjsEt9cmKg8PcGIM
	F85YI4Kx9RLR1tTd/pFjPyRoMSsddSd3W2XRYQvC39FsJw7viH4sr5TWM/K9oTbsWClGuGKQlg+
	dazsWc
X-Received: by 2002:a17:903:2304:b0:2f1:95c8:a71c with SMTP id d9443c01a7336-2f1ba12c0b7mr124820335ad.18.1796701633543;
        Mon, 07 Dec 2026 19:47:13 -0800 (PST)
X-Received: by 2002:a17:903:2304:b0:2f1:95c8:a71c with SMTP id d9443c01a7336-2f1ba12c0b7mr124820135ad.18.1796701633015;
        Mon, 07 Dec 2026 19:47:13 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b793f321sm58800275ad.46.2026.12.07.19.47.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:47:12 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 09:15:59 +0530
Subject: [PATCH v2 8/9] phy: qcom: usb: Keep the PHY GDSC ON during host
 bus suspend
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261208-usb-pcie-gdsc-suspend-v2-8-9d9ef2e48434@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAxNCBTYWx0ZWRfX9UEL+F2KOHQh
 HFpphU1zaGU9dhE6cddlHwl4jxY4FrmNmHIsmT6v7gOyqX7CeoYOmSMf0JA1Guptku0z4EfqtMg
 qeK4sAtZKpGCYKNaoIutGGf8drGqEizJTuWtL+/PbXi2Z1V07kD+bj9yAWb7D2y/lI9iIJYchmW
 i9XF2QTIRHEQW9LEUV/8qFG7XGpw3ho2IPkcrqwD3QSmfU3fjrIucQSc0EZ2yiUQ0Yls1uKSJGB
 BmtUb1t1wsyEEoRmRJTymn4yGbm1WD40yKXrdmQ0ga5kammnKjobOb75tQEtWPT/RTIWrI+reFA
 P7JfKQ/D69QrDpHWmSs7Ne2p/r0qeR11DaLi5EMi3ePbdVFJmw73qtLQNHTqxUgrSSpP7Z/C8S9
 oB3yZzoZWmaaehSokXzcuB8w4cluoVWtdzMy4WL8yt+V0TnFu6BUKZ+dcqKIKYwrKc3dYRaOqYW
 d5cWSvwAG/tLP9gjE2A==
X-Authority-Analysis: v=2.4 cv=JdspPkKV c=1 sm=1 tr=0 ts=6b177dc2 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=-5rFW9DF29b7OOe1maEA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: HFluDJ2XXCDZnubhaC7UfdvM1MKBC6me
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAxNCBTYWx0ZWRfX4pxfAkpSysI9
 CIwcDK6GE1ys6PgFjUMH5+EZzOfbj+f/xpDQcVnONATIuhJ/br+GEB0LNYiI64VUXveaQg2RG+R
 P9Qu8bvxU/LSGs1hYPnhUDJC8Hd9lD4=
X-Proofpoint-GUID: HFluDJ2XXCDZnubhaC7UfdvM1MKBC6me
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 adultscore=0 malwarescore=0 impostorscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080014
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_194716_011206_8C151848 
X-CRM114-Status: GOOD (  16.12  )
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
 drivers/phy/qualcomm/phy-qcom-qmp-usb.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-usb.c b/drivers/phy/qualcomm/phy-qcom-qmp-usb.c
index 6d4a472fedfe8da91fcb0ba4ff4bbab590c0effd..577410515cebca6bbaa633926e490d839f218fde 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-usb.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-usb.c
@@ -15,6 +15,7 @@
 #include <linux/of_address.h>
 #include <linux/phy/phy.h>
 #include <linux/platform_device.h>
+#include <linux/pm_domain.h>
 #include <linux/regulator/consumer.h>
 #include <linux/reset.h>
 #include <linux/slab.h>
@@ -1506,6 +1507,9 @@ struct qmp_phy_cfg {
 
 	/* Offset from PCS to PCS_USB region */
 	unsigned int pcs_usb_offset;
+
+	/* true, if GDSC must stay enabled while this PHY is in use across suspend */
+	bool toggle_gdsc;
 };
 
 struct qmp_usb {
@@ -1956,6 +1960,7 @@ static const struct qmp_phy_cfg glymur_usb3_uniphy_cfg = {
 	.vreg_list		= qmp_phy_vreg_l,
 	.num_vregs		= ARRAY_SIZE(qmp_phy_vreg_l),
 	.regs			= qmp_v7_usb3phy_regs_layout,
+	.toggle_gdsc		= true,
 };
 
 static int qmp_usb_serdes_init(struct qmp_usb *qmp)
@@ -2197,14 +2202,24 @@ static void qmp_usb_disable_autonomous_mode(struct qmp_usb *qmp)
 static int __maybe_unused qmp_usb_runtime_suspend(struct device *dev)
 {
 	struct qmp_usb *qmp = dev_get_drvdata(dev);
+	const struct qmp_phy_cfg *cfg = qmp->cfg;
 
 	dev_vdbg(dev, "Suspending QMP phy, mode:%d\n", qmp->mode);
 
+	dev_pm_genpd_set_hwmode(dev, false);
+
 	if (!qmp->phy_initialized) {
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
 	qmp_usb_enable_autonomous_mode(qmp);
 
 	clk_disable_unprepare(qmp->pipe_clk);

-- 
2.56.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy

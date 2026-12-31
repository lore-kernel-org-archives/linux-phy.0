Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89E12606A691
	for <linux-phy@archiver.kernel.org>; Thu, 31 Dec 2026 15:20:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RupX4Fob;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Vp0n+QPM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kF5A3KWt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=j1FlWl5Gg411ASEsAm4HC2hgQt8uflYaeHiYAiCII3g=; b=RupX4FobKsk6ZdtOckNi1F/YKy
	9GJgI6XoekRrqR7HfCwYEAreFbPwFNBBZGP8egjcqAZBQqgg2dgtzWKCko3hrk9fbud4uAG9w1Wt7
	McRlEl+LuuH2L9SvPrN2LVBr4DhIZTS/YrTCIbx5nf7oYknTq+9Zjjc6Zw0rGVa9kpFCe0u0NLczv
	vF734JkViLaRUUjdWanYDoGN4ecKIIcj0z+NH32LeH8+j4wiaJqoz+3Qsn6OCIPyvdDQxTJq42RIM
	JLC6cL1WzIflgax2g/WGZ3OBCQDf5s+ymUGNvQvHjVwssAGi9hLJnphm96csI0mn+7r1HXiBPFcrh
	bLGwZ4Lg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjHxP-00000000FQ4-1HDB;
	Thu, 31 Dec 2026 15:20:47 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjHxM-00000000FPA-1qNo
	for linux-phy@lists.infradead.org;
	Thu, 31 Dec 2026 15:20:45 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVCfnDw688993
	for <linux-phy@lists.infradead.org>; Thu, 31 Dec 2026 15:20:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kW2wyaQXY3A8VbA87FIqHB/g8/KPZXPubsqJ3+SBoDo=; b=Vp0n+QPMAkgrO/JR
	RPNwajg03AqYX4QdCBvB2u/ry1u5TbEbel7X4eBn/zNLISGXkQ2GiugQ5tcyuFB8
	+5ytBlwiCrtOyAFVpzsJatYOqty5lI/fbl+NbHIoZ1rLP0SX3tq7OCCslYx7+J+E
	XYXR/sRDZDBWivECJDirYMbyr8YyKEQPA/yZVYXv7HIq5OvO8UscvaFVtIdjqT4C
	Ww7vyIOebq77KnY2YjL6IRuDVvtzvehoRj9ox8cJ3HLz7ocWcdEYn3ZRYWET1qGT
	2zUavbx7CKaEiURvHDvlNG2uR8Ah81PCloCoPRJnw5ZjSfGCl4cuMrdeiHg17jad
	fszoUQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwp3y0h59-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Thu, 31 Dec 2026 15:20:44 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-95266775625so1596414585a.2
        for <linux-phy@lists.infradead.org>; Thu, 31 Dec 2026 07:20:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798730443; x=1799335243; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kW2wyaQXY3A8VbA87FIqHB/g8/KPZXPubsqJ3+SBoDo=;
        b=kF5A3KWtYZO7VQb/PiF7aKz+wgnA5nKoA6vAzPmvC1iB6gcc0uYtuQ/77g0viVg+Hr
         8EiK9/dWSrqQ+Yg5sKw8Z1qIJkfMXEyNaJ6NRluXlN3UAYL3NoaGW6kq0cJjyBWdMQqK
         5ujQhHsRiwWNEemBJ/EPuxoR92+l4hiBP4PDnU0lyOPHo1WEKSrQg5QCrbYMW3AzMpJ2
         UG9TdNH/+YxE5v69qdqN8KMeirQFF2mw9x20eDHrdjUORmx/apnZ0hp2rv6Jqnqajv2x
         43JTWkTmxsrj4GTOrXu25xGFjrzAGD4mUJgwomCRMFL7wQCQmFGY+JOSUCAxtx0/8BTI
         5H2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798730443; x=1799335243;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kW2wyaQXY3A8VbA87FIqHB/g8/KPZXPubsqJ3+SBoDo=;
        b=E6kQ8rI1DORGa2sEVVdajpFwNLYe7BYsSyOvdzKpggpq3KYPodjvYk/hdHmWfXJOFn
         AX/HXdmqMyNN05YVm0KK9Hf/nS1v0fd4CJ/fVLuYW4yjuonjBbc3eWXlECE8Dsq45qOZ
         /ZwAj4lGhIIty337t9eewOiurqC8Fx2AblY1JqOKrZfEJqMs0wZagdbzJ+Dg1VW/ebN8
         YGLH7Ao5OSldMJ6VVJEb4RkIdi5oo/1bb0b6M5ylxWKQFr1t+OiuarD+sUJmDMS/gMYS
         IJE5pa2mdpmD+v0ztpntlitqDTM7++o6PqaDYpuCCv9in5aUjEFWm8yoXl+OCWZCBGXG
         vs5A==
X-Forwarded-Encrypted: i=1; AL+hErEodmu7EIAyHureix1KfPgzp52splQkCN2LkZJSz4NjggQFN4KsNibU5t+1YHU3BLtmKWEeBfFgmfY=@lists.infradead.org
X-Gm-Message-State: AB4q+uH8R35Nyc4SttKZ2XPxBaDCKanhyLEhfRkjPfi15pkZCUonqhub
	k04OUklYy2093K2rxHp4ouv/a8++DmW+wymMr8qokxmoiV2xJ07vnSQ60/Jtf2AmxoGjVcbGCA0
	0I+YnO8V+0lxgisM7mZdk0CapdMZ7juekwgdhwfL02T2TqlHlyzRdP6n1qmn1jpvVNCi3
X-Gm-Gg: AZFdTZcyD0+c7x9SXmT7cxvveIBC3dKCURGn4+PS8fIfO/IyhWry86jtLZyGNZ4GbqE
	i4a8D1LzTjMQ/sxCYXo+2C/qt2JSkmkWuTt+mYkIZg/obzbCjOV/85JYCVMJzhn62xFgbmO1Oy4
	P7vhS7HSWEoMb0yr1FQdnltcLYKWANFud2VDiWt8THmbojmPOcqMS5firrnIJlkgwO20W4DOMuL
	FMMWKzV/364dgeSbXuHDcugC/yWQPU+Ekp7RRo1syhU48vXJwoPhHSb1rA9LummEpCowQExRJ9I
	uHcOp7P0a3mfGiYJy8iVvYtdlIasRlYmcd2Q2ncx/8GMn4d4MgNm3N2p1cSuEkPAB4zKJVAVkBz
	rjYUTlcNknfkgwFt3GSbRPFs6UfT4WLVTbVGS3idr9Zg4gpQ1ETwK0jW0pV/2aMnMsN6zhgOkGV
	rbI8QL1GRNQSTlkoiyP9ZpTfYmD8kTwnLHFSNUYw8YiJyW4dSs5Ht8G/LAdyFCNUB3l6OkxSBw
X-Received: by 2002:a05:620a:3915:b0:947:7f5e:2b64 with SMTP id af79cd13be357-9562b366658mr5343083785a.18.1798730442813;
        Thu, 31 Dec 2026 07:20:42 -0800 (PST)
X-Received: by 2002:a05:620a:3915:b0:947:7f5e:2b64 with SMTP id af79cd13be357-9562b366658mr5343075785a.18.1798730441973;
        Thu, 31 Dec 2026 07:20:41 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3cb86e62c4fsm22841631fa.36.2026.12.31.07.20.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 07:20:40 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 17:20:17 +0200
Subject: [PATCH v3 4/7] phy: qcom-usb-hsic: engage HSIC mode from
 phy_calibrate()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261231-msm8974-usb-hsic-v3-4-d48dbdedb45d@oss.qualcomm.com>
References: <20261231-msm8974-usb-hsic-v3-0-d48dbdedb45d@oss.qualcomm.com>
In-Reply-To: <20261231-msm8974-usb-hsic-v3-0-d48dbdedb45d@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-usb@vger.kernel.org, Peter Chen <peter.chen@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3025;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=76Wad3evzQ/cpKnofDp+HvrxeO34iWBMIdKASCzVijc=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrNnK7Ysf7CpSV6WP3/O2f4G67Nrfnw7x5pJ9Io
 mEBG14o2CCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazZyuwAKCRCLPIo+Aiko
 1TbmB/4kA8rufZunAnA7p3Wn+4d+hpkJbNo7vKYbbljot8+ry9nUCegda2L4ZCIVIAlmo0mqq4Z
 YDEAPzspmKfifNPU1hzlBrZfUTR7tQqLYI5F1KEioYZ2sqht1yirPAQHcsmMjjU4wyg2zBSIJgj
 +eS0Nkxc+6e0pBaIxXHUX3m8RqmoxN6t/3K+UCpA+qPPjANlcczh5u6jKuTM3CFOkkN8s0Pqa9u
 lCgSf4Ebr4ocxh7lpChWTilIG5cMQ+Ko2YKxbBGYNbGtFTQaHaDn/DqjRYs86V0H2VAUw6OYEFY
 VmEjtSjI8swnF4DMt2S6+/7F73Wp+HlYrwd8tKwcD02HylVQ
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: JJljsT85BOealR5jzkEZwp-BeGEQ40aV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA2MSBTYWx0ZWRfX+7MkkUWWhenV
 tugP66wtbo59KpzzHGqnchmCVzT6pdM6BEyZfhiV8J7dwrPFt//vTwx8xQcX2662s+HTxggPKgg
 ePjbP6Z/5jA7UjNldYHySlc/AcjXPkI=
X-Proofpoint-ORIG-GUID: JJljsT85BOealR5jzkEZwp-BeGEQ40aV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA2MSBTYWx0ZWRfX/5+M8986S6u+
 H/4FPQWksSKIX1MidtRd7qFA1kI57GAOy48lGkWTFHHzm7AS3CAgubR/LuB2yjF8kkNyRfWmDI5
 GaERbgmrrGh+DACKT2W9pBg6tkjAa71tavfzj1c8+z7iC9I5ad+VESx8qQf3j8Y+ZnOCaMCachF
 IuvYN4dVFrAzl4z4Sk6Y2B4SUvLPrJaVlsYQJactYwXmNPL4xrkj7b4o9edKHncDiy5lqqt9KaK
 vDpoO3iJdwaW89VeinWQzTLZyER6T2ASvpRT94hDZbHw/NstwAs0ztHw2JVAS4rDXWZr8V8+Ve9
 VgogZ/G88hXTm1OKQ8lIGaJMAshZFJbQ0yPimRDRdWsvKRN9XHsdjUtKqt7fw+/evBcD94rsE2k
 Nzvnxvti13bTwk8Bu11Jhd1exrgD+PtDlgFkhEWLZhOaHe+DtBLzO+QUbzxePjZpOSH6Y2lLmgK
 n0/IxDUduZ+AG6eTjzQ==
X-Authority-Analysis: v=2.4 cv=IZISymqa c=1 sm=1 tr=0 ts=6b3672cc cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=0xrA-bSJ-g1zX4FYa4YA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_04,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 clxscore=1015 spamscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310061
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_072044_486414_78C4CE43 
X-CRM114-Status: GOOD (  18.07  )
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The PHY power-on sequence ends by engaging HSIC mode. With chipidea,
power-on runs before the host is started, and the HSIC connect of an
already-present device is latched at the moment HSIC mode is engaged:
performed before the host runs (and before an onboard hub is taken out
of reset), the connect is lost and the device is never seen. This is
why the APQ8074 dragonboard USB4604 hub never enumerated on mainline
while the vendor kernel - which performs the whole PHY sequence after
usb_add_hcd() - sees it on every boot.

Keep the calibration setup and the pad mux in power-on, and move the
HSIC mode enable (and the auto-resume disable) into the calibrate op,
which the chipidea host now invokes after the host is up and the
onboard device reset has been released.

Fixes: 605b8652f7f0 ("phy: Add support for Qualcomm's USB HSIC phy")
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-usb-hsic.c | 32 +++++++++++++++++++++-----------
 1 file changed, 21 insertions(+), 11 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-usb-hsic.c b/drivers/phy/qualcomm/phy-qcom-usb-hsic.c
index 46f3a64f728b..a5bb386b2103 100644
--- a/drivers/phy/qualcomm/phy-qcom-usb-hsic.c
+++ b/drivers/phy/qualcomm/phy-qcom-usb-hsic.c
@@ -63,17 +63,6 @@ static int qcom_usb_hsic_phy_power_on(struct phy *phy)
 	}
 
 	ret = pinctrl_select_state(uphy->pctl, pins_default);
-	if (ret)
-		goto err_ulpi;
-
-	 /* Enable HSIC mode in HSIC_CFG register */
-	ret = ulpi_write(ulpi, ULPI_SET(ULPI_HSIC_CFG), 0x01);
-	if (ret)
-		goto err_ulpi;
-
-	/* Disable auto-resume */
-	ret = ulpi_write(ulpi, ULPI_CLR(ULPI_IFC_CTRL),
-			 ULPI_IFC_CTRL_AUTORESUME);
 	if (ret)
 		goto err_ulpi;
 
@@ -85,6 +74,26 @@ static int qcom_usb_hsic_phy_power_on(struct phy *phy)
 	return ret;
 }
 
+static int qcom_usb_hsic_phy_calibrate(struct phy *phy)
+{
+	struct qcom_usb_hsic_phy *uphy = phy_get_drvdata(phy);
+	struct ulpi *ulpi = uphy->ulpi;
+	int ret;
+
+	/*
+	 * Engage HSIC mode only now, with the host running and the
+	 * downstream device out of reset: the connect is latched at this
+	 * point, and a hub that has already booted asserts it right away.
+	 */
+	ret = ulpi_write(ulpi, ULPI_SET(ULPI_HSIC_CFG), 0x01);
+	if (ret)
+		return ret;
+
+	/* Disable auto-resume */
+	return ulpi_write(ulpi, ULPI_CLR(ULPI_IFC_CTRL),
+			  ULPI_IFC_CTRL_AUTORESUME);
+}
+
 static int qcom_usb_hsic_phy_power_off(struct phy *phy)
 {
 	struct qcom_usb_hsic_phy *uphy = phy_get_drvdata(phy);
@@ -97,6 +106,7 @@ static int qcom_usb_hsic_phy_power_off(struct phy *phy)
 
 static const struct phy_ops qcom_usb_hsic_phy_ops = {
 	.power_on = qcom_usb_hsic_phy_power_on,
+	.calibrate = qcom_usb_hsic_phy_calibrate,
 	.power_off = qcom_usb_hsic_phy_power_off,
 	.owner = THIS_MODULE,
 };

-- 
2.47.3


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy

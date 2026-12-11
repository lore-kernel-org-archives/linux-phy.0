Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CC4D606A32E
	for <linux-phy@archiver.kernel.org>; Fri, 11 Dec 2026 06:52:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=480Ltkoa;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WvfvPv7r;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B2vt9SGo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=oQ75SorhmHc+tWTSri4cK5SbYPl6vYIio7caXA+c8PQ=; b=480LtkoanE57PbChQ2G9qtHgCD
	O2IbxgtUgwM9l6hHAHniK4ffmZfoDlt+mNkif8SB01FH/xetIRI93AOyfKtC+fyF6STEW9fJTt6y8
	BstK5Px784g2kg52iOwEqOxyfg4ov34n4B6ecy8Q6ZzKfG6mmq4vU3q4ueN19VGkE6oSMUErt2BX4
	oPVGukjh5IBrM0egU7brXzhl+rQWE4OSne2nYY9vVtom4oaARipa7WPqIMua++73drUxSzAbWyM8+
	fZBmd7PENh7t9kS5Y7h5tGVi0u8Uq6lWM8jWUAM/vD62ozYzRc8xDSGf2cHEEmBt2wgZmSouA60MM
	gmHWHUnQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbuUZ-0000000HTlI-0FVE;
	Fri, 11 Dec 2026 06:52:31 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbuUW-0000000HTkA-2wnM
	for linux-phy@lists.infradead.org;
	Fri, 11 Dec 2026 06:52:30 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB6JJaf3924078
	for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 06:52:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=KBoirtUk+6ZCTpClWxmeay8g9lIyfLTYXWw
	CaXpFEXw=; b=WvfvPv7rWXIIYDVZ13gERi7JwzUpzEWerQYthDfeuO1MFG2M0EA
	m4jcztFU/6nWxDJ4ovG24UaCWRlVZcvfTo5olRfsHRgi2TylEX03rvOOgm/6p9Cb
	vvHeKr/ijONixjNcQRvyMUiPL7kv4b9ipZw38vN/jf2Ud0ZuRndI+7ypJXm90GY9
	3KhCl1HkiQrTlNBiaOEu083tjV1qNDOGHFbsHmBevYfOrizfXoeSHUl04IGeUfl4
	15S2ClizIQJuuH2SPA9NEBt6I60oRVegbgubkBfMuIoWEffb9xyVYn86+7WWp6SP
	Pc8Cvs856EQcMLq+/RQpCDtvJvgRO9xsqBg==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt903mx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 06:52:27 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8b60129a46eso668094b3a.1
        for <linux-phy@lists.infradead.org>; Thu, 10 Dec 2026 22:52:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796971947; x=1797576747; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KBoirtUk+6ZCTpClWxmeay8g9lIyfLTYXWwCaXpFEXw=;
        b=B2vt9SGoOCQeXr41jGXqe/nzF5fsR4+sRY6KhYvHYJRX35Sz0GTTQOI958w1BkofQE
         ObqhQwITJJxDHeaKN4rtLHqF2u/5LBdnflaHWkpb7nwHzsPQF/5K93uDkYrDhGClmXz/
         JJP6PIOUSGcqHQelce37DFFQNn06AKb6v94tfI+cyIOwu9jSzr4/sTPvfPYaOz1usq60
         GHVHmuOgY3asqwV8jHd2GUVCoEaG2J8Kh/T6MRWMKDiz85QUTGDZpfC+eyDYGXTD4TbX
         Po44nbyO3l1/nl+aPjzimdMcQl1+fkgB+sdW3GCvdXQNF2fz4dSHQL80yHKPRzaeYb4q
         5EHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796971947; x=1797576747;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KBoirtUk+6ZCTpClWxmeay8g9lIyfLTYXWwCaXpFEXw=;
        b=ZZBDPt9S8GAnd0P8Y1CwsmlL22JNoaOEUlzdIR5OUR7BegK2+2RY/Mwt0ohbeD49aK
         oB3g3JwmQk8ItPKWjx3wmPFLC+ADaxDxMGaIs7QHuT2qMs7oBImXw4sZTbQ785QGBSzy
         IdCyGg4LGjK/dhKoC53HozL8MEyJZVcvTxW3zBBvYh3r3ThnUvAQIbbpRLGsCyhG8T2g
         t4pMlHdbFM1k0bAe83zvsz1jDLcn18D8RH0EY0X1F4BKnafZS5s1VEMpjYztPYLzKEfQ
         JEg52+FZwJz4B/kbK7s6r7S8XbzZW25DSJBxqw+n/jKEb1X7v5qKzGQDjp8AvhsoLXFm
         a1aA==
X-Forwarded-Encrypted: i=1; AL+hErEAAcg7na5L/WAaVlApKO0D3UbS+iZeKqCUYq6Utuz8zvw1EgQfEMiQLgxIAmTIBLfxqvyyQr/LOJs=@lists.infradead.org
X-Gm-Message-State: AB4q+uEF+xIgF15gS6IWDs7X2Enz/1UeZaDbteJ56etJyiM03W5VkN8k
	2zEebKVO26FNTD5ak+M3BiEkC2H4XJADIf3BmVA6R0CFWHCGsQkI7BpOZKWvz2tB8XLTGlNI6an
	zs6sNpol92SUNNllsxLe8l2Cih020sy3yDGU/ri8qkptq6vhM1hfsGpzbjHSXmW6V8bnY
X-Gm-Gg: AZFdTZd66OpguC+/k6SkxvYGP7SMFrF8bjwD534QlZd8vgMzoa0Tju94SNAkaEWd3sX
	JqAIqg9Xmcmph3St9vOMcHH0nOeqeLNm/rFYpKZ7StaIZyeUXsm0bZd0DmOnirLizY/1pZx2zZ1
	dwnQLqnzSTTkabIGfyH15iqZGjM4kU2Q2TJcc+LN4zDAJOg1Vs/zN2ld4uAaR3M2ZZ/5mq9K1I3
	PJIbrXkTW/JbpMuYtWg3F/n9p43Cn2CXMpJhlC6ZjpBkvws1CWUk/UWN+pP0U8ogyL9vrXA5yoU
	rpX2W9zUwfpIWmjx4NgNDf9O4jyOcVbCc0Xw7Z0NMKBs+Q3bhatG37zZOO4tsAwA+uihbATBLct
	j+fEVrhgfB+Sq6dW1V/7TKTYM+uHhzZTT529scOfNrllGDvw/56BMvsAxAxL1inuFTv8fW67NbN
	0aJdE=
X-Received: by 2002:a17:90b:4d05:b0:3b4:1c0c:6863 with SMTP id 98e67ed59e1d1-3b8ba01e222mr1394645a91.0.1796971946391;
        Thu, 10 Dec 2026 22:52:26 -0800 (PST)
X-Received: by 2002:a17:90b:4d05:b0:3b4:1c0c:6863 with SMTP id 98e67ed59e1d1-3b8ba01e222mr1394626a91.0.1796971945890;
        Thu, 10 Dec 2026 22:52:25 -0800 (PST)
Received: from hu-taparana-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc421227sm1260530a91.3.2026.12.10.22.52.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 22:52:25 -0800 (PST)
From: Tapas Rana <tapas.rana@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>,
        Andy Shevchenko <andriy.shevchenko@intel.com>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org, Tapas Rana <tapas.rana@oss.qualcomm.com>
Subject: [PATCH] phy: qcom: eusb2-repeater: reset the repeater and program host CM.Lx at init
Date: Fri, 11 Dec 2026 12:22:20 +0530
Message-ID: <20261211065220.590630-1-tapas.rana@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAyNyBTYWx0ZWRfX1PyzdDRo6gZz
 R6PpDZNDMW0xv61DotnEDSPCxbrjfLCjNs6YU9/8+HeaepSr4cjM07P7heOE4ujshFrZROG1jvJ
 J9pYStPIdHakGAUOMnKEgRl0r7S1tMw=
X-Authority-Analysis: v=2.4 cv=VJBIDNPX c=1 sm=1 tr=0 ts=6b1b9dab cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=KzvK5zxCEOStuqtJZ78A:9 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-GUID: NWfwiRuOtVgvq8d9y5ly32Znm8Ul3XlK
X-Proofpoint-ORIG-GUID: NWfwiRuOtVgvq8d9y5ly32Znm8Ul3XlK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAyNyBTYWx0ZWRfXxX1QHwSprrH6
 dT4tOvZ0UKINwIfxzXq/MMmAu+JitDtwtiVbgT8F/7xXfjwPBIKkUqkn3oe6zWf3gApL1K5c4Y4
 8WQk1I61zomCmjRhKouh9IcLj6IPL6J28k/bMJZ3r7wiPwbCq8duzI4g4f7iPZgFF+vXQ2wDCrg
 dDlktnxMxZhJ3SPTzr4yjETA1cYvnWzyO/08d5fwYaCRU1O8rDs6vKHstiCMaDdnJi5wENc2QG1
 +aMlBQiGkkAfRvNqreVpgvMAr/s89zp5TDHQ96diMl04I/f+c+7kIHqNYU6zeBCrR7vUlRU6n8O
 jod/bQjZlN2qX0487s29a6A59uVeukBOfse3XLY0cjKiilihL/2cZpQ+kcuCPO8Iw7QqHjkD9KQ
 1xVvPJll7NTeg8AiG9FM62s+hIvr+nq09JeAMgw+gwNWfzC0tld4UWn0CYc03vKVAQfV/NpQz+b
 mbzlyzOoVj4NORHTuKg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_02,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 priorityscore=1501 clxscore=1015 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110027
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_225229_288044_B89EB224 
X-CRM114-Status: GOOD (  18.00  )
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

The repeater init assumes the hardware powers up in a clean state and
that the host-mode CM.Lx programming can wait until the first
set_mode() call. Neither holds for a device that is already attached
when the system boots.

The bootloader leaves the repeater enabled, and its supplies are shared
and always on, so the repeater survives a warm reboot still holding the
link state it had before. Unlike the PTN3222, this repeater has no reset
line the driver can pulse, so a device attached across the reboot keeps
the repeater wedged in its previous state and never re-enumerates. Force
a clean state by toggling EUSB2_EN_CTL1 off and back on at the start of
init, before the PHY re-initialises the eUSB2 link.

The host-mode CM.Lx programming is only done from
set_mode(PHY_MODE_USB_HOST), which the USB stack invokes after xHCI has
already powered the port. For a device attached at boot that is too
late: the repeater has entered an Lx state and CM.Lx is then prohibited
per the eUSB2 spec, so the programming never takes effect. Perform it
during init as well, so it is in place before the PHY and controller
come up; set_mode(PHY_MODE_USB_DEVICE) still clears it for peripheral
operation.

While here, widen the RPTR_OK poll timeout from 5us to 1000us. The
5us timeout was smaller than the 10us poll interval, so the status
register was effectively read only once; a device that is slightly slow
to report ready could spuriously trip the "initialization timed-out"
path.

Fixes: 56d77c9a10d9 ("phy: qcom: Add QCOM SNPS eUSB2 repeater driver")
Signed-off-by: Tapas Rana <tapas.rana@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-eusb2-repeater.c | 21 ++++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-eusb2-repeater.c b/drivers/phy/qualcomm/phy-qcom-eusb2-repeater.c
index 89bc1c89fc85..79497f86993f 100644
--- a/drivers/phy/qualcomm/phy-qcom-eusb2-repeater.c
+++ b/drivers/phy/qualcomm/phy-qcom-eusb2-repeater.c
@@ -3,6 +3,7 @@
  * Copyright (c) 2023, Linaro Limited
  */
 
+#include <linux/delay.h>
 #include <linux/module.h>
 #include <linux/platform_device.h>
 #include <linux/regulator/consumer.h>
@@ -153,8 +154,26 @@ static int eusb2_repeater_init(struct phy *phy)
 	if (ret)
 		return ret;
 
+	/*
+	 * The bootloader leaves the repeater enabled, and its supplies are
+	 * shared and always on, so a device attached across reboot keeps the
+	 * repeater in its previous link state. Toggle EN_CTL1 to reset it
+	 * before the PHY re-initialises the eUSB2 link.
+	 */
+	regmap_write(regmap, EUSB2_EN_CTL1, 0);
+	usleep_range(100, 200);
 	regmap_write(regmap, EUSB2_EN_CTL1, EUSB2_RPTR_EN);
 
+	/*
+	 * CM.Lx is prohibited once the repeater has entered an Lx state, so the
+	 * host-mode CM.Lx programming must be applied before the PHY and
+	 * controller come up. set_mode() runs only after xHCI has powered the
+	 * port, which is too late for a device attached at boot;
+	 * set_mode(DEVICE) clears it again.
+	 */
+	regmap_write(regmap, EUSB2_FORCE_VAL_5, V_CLK_19P2M_EN);
+	regmap_write(regmap, EUSB2_FORCE_EN_5, F_CLK_19P2M_EN);
+
 	/* Write registers from init table */
 	for (int i = 0; i < rptr->cfg->init_tbl_num; i++)
 		regmap_write(regmap, rptr->cfg->init_tbl[i].reg,
@@ -184,7 +203,7 @@ static int eusb2_repeater_init(struct phy *phy)
 
 	/* Wait for status OK */
 	ret = regmap_read_poll_timeout(regmap, EUSB2_RPTR_STATUS, poll_val,
-				       poll_val & RPTR_OK, 10, 5);
+				       poll_val & RPTR_OK, 10, 1000);
 	if (ret)
 		dev_err(rptr->dev, "initialization timed-out\n");
 
-- 
2.43.0

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy

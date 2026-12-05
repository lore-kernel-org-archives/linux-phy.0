Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9282C606A681
	for <linux-phy@archiver.kernel.org>; Sat,  5 Dec 2026 21:49:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=l8FHwhIP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D19PDfvI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P2ZbKWH4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:MIME-Version:Subject:
	Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=0rRfkypYNYgdGLEHlXfwFzspCZE9ih+Oqh0eFzEP8Nk=; b=l8FHwhIPN3mG4EuCQw/JdWM25N
	GekIO3u2NTXlmlzImVjDaKOeOuYZZqKshujhERy6BG9sFHxpAPor14Rt/FbZOe+/9Qmu7hbqKNq6h
	cN0/Ye9rGy66T9RHXBgINE8JZgRjnq0uPj6ftxyMTdPjF1kD/jVyqXz+kWApSRbJf3IJvQAfzDUE0
	t4kBM9BthrjgOSkBRy7iiKIhEv+BNRvCcsNFPT5PJAQrji4g7PuEd0WOLXqazF0EgbUKW9sfmpWqj
	1BMM+Vu/LKKCG9eIScYX9ERtfEg4+RsvPnLnn6GY4oM4B4kfcstPqcZPe36YdHMAuc8GYmcp2Ut4J
	sStEHC5w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZxda-00000002v4B-1Du6;
	Sat, 05 Dec 2026 21:49:46 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZxdX-00000002v3q-1zaA
	for linux-phy@lists.infradead.org;
	Sat, 05 Dec 2026 21:49:44 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5K61OI2786153
	for <linux-phy@lists.infradead.org>; Sat, 5 Dec 2026 21:49:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=4XNgsrSAOpb8egY9me+oIq
	5fNCZJeIqD+91vwaVCoRQ=; b=D19PDfvIIv2kO76GP28/CQOq8YM/8HdUMAh9G2
	c/ajKIIRdpkQzJ2sxjUwaj0Notd4oeLqB2yAI0OfGrvVHQnNq2wxxV/5HPLiYGh1
	Rvp1uuEySspOUHz5nZlbvcOWiBqlnVMvhGaXe3jeTe9kgSKgXqySHbAiGloNZaK4
	G8CEZTKmuvSyuMlEs3NNHCM7AR2siqDpbnHfMFY9xsxU2eOlfTJjFrnn2DcCyyMk
	eRfmGlld1xMYwBuz1pyOgTMLdIptKN/yrBiUc6Z+nDGjqKvXmrx24MpjtRUKTYFo
	mqgtvJ5BplbHh70nmXbPQBHXFlpUFYK7f0GcC8LA5T2lC1CQ==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbpc2635-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Sat, 05 Dec 2026 21:49:41 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-382af5cfc58so5945662eec.0
        for <linux-phy@lists.infradead.org>; Sat, 05 Dec 2026 13:49:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796507381; x=1797112181; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4XNgsrSAOpb8egY9me+oIq5fNCZJeIqD+91vwaVCoRQ=;
        b=P2ZbKWH4kWolJIKO002SHnjyJXoub8Myl6jOWqxsoTj91HcoT0Pcym5rU7aWeKpDG+
         gXnvEJmPuYI58Zj+mv5T7q38KTB0kzpPg2Ag4GcfuER0W4unLDC1kUYDITqxOBJsj2no
         DwdgFLmAKqdOGX6PiqimRT4Nw7g245tnTW1TPy3rkr2kG3loWGi7Ra3080nAYz3TtZNH
         yciOsC63xkXp91md3vmlE+Rj29MOcxzuo80iY4JEIzDra5x1x52rkBmcUrCoHAekyVgA
         iFfk2TNjH7CxhPc47PSjXs/91okK/iP/gBj1Rsd3qPppgjIUGe0C/kVmdnKUfs2+QxMF
         lFfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796507381; x=1797112181;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=4XNgsrSAOpb8egY9me+oIq5fNCZJeIqD+91vwaVCoRQ=;
        b=rx/9jOBYl7z7fPbowW3e6bS/H+EgRn+6nyJC4/f97O5HvzqszD7S7Haw6/qjUaa/kt
         wP+/UzaYiH5kqXPGmRhkEZ1TtG9/02sr8r/si9GGWMiw4i5tAT7kqdR2Kfp+aI9jaJSR
         wllbG/CRejihhqCUpuLT4tOq21k5JXI3/lK11a3OpFjVwn7cWD3+MrqkYkZC4U5mWQyy
         +RX4C4etotw0upcFA+yMsMT1sL4q2ffGRJ9yTqwQ9QGuK4X0pjnXd9kWRo18i+OfmeHZ
         J5Q3/AaJnjH7jlwtS5boMdsO7TPJtCpBqq0YV0ltwfVZOMJ586gJksuW6T893lRGXJZC
         R24g==
X-Gm-Message-State: AB4q+uEfMBmTodbFAROva6uxvyTTc/bRDAmtZsjgzblWJrfJCjSt5C5W
	x15ncpCYmqpxY60IbdulakyyAfhAxINKswzb1Lz53depng1AxgV+FsiW/zpLF7UqXdEUylgnjEx
	klQ9NBnUsH9BBReCB+pnSoh4+R4PwAAo/Y43B9O02UGYwl8kWRUCWrZKtoYJvR/j4SEqmhxuVkR
	/B
X-Gm-Gg: AZFdTZeAAhVSUAbwNzGZk4TpDc8OXCDCbsVNrnbmqypXuKQgtoiZklWb1dobWUPcwhc
	8pODFsR8Kt+Lg71ChzARXBunYqPFWvS/EnzYp/BVFPs2jXBIw1a24PcsJVV514Y9E8oYQVSbK8X
	RC0G4S+UpFpCne0seaS9K/unc8Z2CvGX1qGEi/nJ/0bWS+lUBKCMo/6UsEPQFsnMMFWesBCwd+3
	CL9MRC5cCKamRY6tYD0FqvPWCNab7h1og/iHTkonakOQk8r4UI7uCDPHCx5s/NDToA4JYLp/oWn
	fwOvgT6Alx2/X/9OgaE2AI1a9UI64x8/8u0+pWHqTEyEGaKdoOeZqOnSRm6y6tJn+4DGU2jKkLQ
	Hih+e7t0olFodj+alwG0tjEYxgJcumwOObCCvQdf/k2Cyf/z+E6xJp1PCUFPw6aDGiRlUeZN1yQ
	PDGza/pp7CLG8g6m42WPEaeCvNV/xAuTvLefZhB1nhLw==
X-Received: by 2002:a05:7301:4005:b0:386:ebc5:3dfe with SMTP id 5a478bee46e88-387521b78e4mr8631485eec.22.1796507380710;
        Sat, 05 Dec 2026 13:49:40 -0800 (PST)
X-Received: by 2002:a05:7301:4005:b0:386:ebc5:3dfe with SMTP id 5a478bee46e88-387521b78e4mr8631462eec.22.1796507380173;
        Sat, 05 Dec 2026 13:49:40 -0800 (PST)
Received: from hu-kriskura-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875220c35asm24196457eec.22.2026.12.05.13.49.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 13:49:39 -0800 (PST)
From: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
Date: Sun, 06 Dec 2026 03:18:00 +0530
Subject: [PATCH] phy: marvell: comphy: use PHY_MODE_USB_HOST/DEVICE instead
 of _SS variants
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261206-marvell-comphy-phy-modify-v1-1-b9390fbbe838@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAI+GFGsC/yXMyw6DIBCF4Vcxs+4kSL2kfZXGBeBQpxExYI3G+
 O6iLs7iW5x/g0iBKcI72yDQzJH9kJA/MjCdGr6E3CaDFLLKpajQqTBT36PxbuxWPOd8y3bF+mk
 Lq8XL1KWG9B8DWV6u9qe5Hf/6R2Y6g7DvB151URJ9AAAA
X-Change-ID: 20261206-marvell-comphy-phy-modify-73f4fb09c75b
To: Miquel Raynal <miquel.raynal@bootlin.com>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org,
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796507377; l=7411;
 i=krishna.kurapati@oss.qualcomm.com; s=20260707; h=from:subject:message-id;
 bh=mGka1Zeper7VX2//D8q/WgW0JcIaEQ3Rv6SLDIvlHAQ=;
 b=fdTxZZLfgoS1IUBDk0b5WUHSIJD6KR+tI28DTJas9WDiYMkkv/f1vRLSOhzc+2uxAjiWTP0O4
 Q1GA8ksJUcDAgjWZx4qBsePGGNwD/U6TnZm6C5Kdil9DXY42yiHwuXQ
X-Developer-Key: i=krishna.kurapati@oss.qualcomm.com; a=ed25519;
 pk=6PmiuwGCdov3wRO+bdmRlRxRtmJyDKz3ED57LLPVgds=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA4NiBTYWx0ZWRfXxhaGQ3C1WWrZ
 ylgrDq/LETEdglYpAy8JTsWWMqXBRDgI5WELoBW/GcJ6dubwxBPi3AIKaUuF7rQuvOHBflNaVyZ
 knIkCpT+eKnzh3hrK+fLwE6ik1oyyeo=
X-Proofpoint-ORIG-GUID: SNCuWyGXVM_JDtaqVGN1cKhmGgPwGPQn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA4NiBTYWx0ZWRfX+92fObxhaR+r
 NlBy5aOrxjqUR2v+ml0Igcoxh40BFdXMkrscT2xLSq2YA7SKNGVyhCBogyZIMjxDo0aVH9Oi3+h
 CdHqDFXst+CJVPxjbUSoD+ziTcYNFgNp0jMTietDI7AaR0NtaY+2Sv4ZGbLRX/LmshaSfMY/CHi
 2PW7w7eOTjfv1n2fN738DBIH+2gmVSZVHMGdOcN0wYui5XZc1VJIHIprmV8F3lwIsqMhskIsf7a
 vOo+RESKxHyI1qc44G0dDGUcLmSugy3W6bMGIdlbmuXIZK6ncJrPvN+doEq6HEzeDqZntkNs6SL
 KS/7U22TId6B16BSEvmSl7ACHYiqaucKIu2yqMx27cIZEUoB9LqpYJJTLycixUEj9QtlAIOMkyX
 8N65ZevhITjcQByckA6u0aYuIVvADnvCroYD6GUlJGh7FF29e5Rh+cEwZdc0h+vJhBbwiMHjUZq
 /NqTbnlKXROUwdzk5qQ==
X-Proofpoint-GUID: SNCuWyGXVM_JDtaqVGN1cKhmGgPwGPQn
X-Authority-Analysis: v=2.4 cv=BI8mP1QG c=1 sm=1 tr=0 ts=6b1486f5 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=wIjXM40HToEjM8NqIHIA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_06,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 adultscore=0 impostorscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050086
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261205_134943_679370_60DE953A 
X-CRM114-Status: GOOD (  20.04  )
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
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Both the A3700 and CP110 comphy drivers used PHY_MODE_USB_HOST_SS and
PHY_MODE_USB_DEVICE_SS in their lane configuration tables and dispatch
switches. These _SS (SuperSpeed) variants were used purely as structural
markers meaning 'this comphy lane carries USB3', but the USB3-vs-USB2
distinction is already conveyed through a separate mechanism in each
driver:

  - CP110: the firmware mode field (COMPHY_FW_MODE_USB3H /
    COMPHY_FW_MODE_USB3D) in the same configuration table row tells
    firmware the lane is USB3.
  - A3700: the lane hardware is inherently USB3; USB2 is handled by a
    separate UTMI PHY driver.

The USB controllers on these platforms are XHCI-based (marvell,armada-
3700-xhci / marvell,armada-8k-xhci / generic-xhci). The generic HCD layer
in usb_add_hcd() (drivers/usb/core/hcd.c) first attempts phy_set_mode
(PHY_MODE_USB_HOST_SS), and if that fails it falls back to phy_set_mode
(PHY_MODE_USB_HOST).  After this change the _SS call returns -EINVAL and
the fallback to PHY_MODE_USB_HOST succeeds, so there is no functional
regression.

PHY_MODE_USB_DEVICE_SS was never called by any upstream consumer for
these PHYs: the XHCI host controller only sets host-mode, and there is
no gadget/device-mode caller that uses the comphy _SS variant.

As a prerequisite to removing the eight speed-suffixed enum phy modes:
PHY_MODE_USB_{HOST,DEVICE}_{LS,FS,HS,SS} in favour of communicating link
speed through phy_configure(), remove the dead _SS arms here.

Signed-off-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
---
I don't have a device to test this change. Hence compile testing with
W=1 now. This is a pre-requisite patch to remove the dead suffix enums.
The effort being put now is to remove the speed suffixed enums and replace
them with phy_configure API to let consumer drivers set usb phy opts along
with phy_set_mode call being done here. If the maintainers decide that
this change is not dead code removal and _SS enum is intended in the code,
although no one sets in the tree currently, then phy_configure can be done
from consumer drivers.
---
 drivers/phy/marvell/phy-mvebu-a3700-comphy.c |  8 ++++----
 drivers/phy/marvell/phy-mvebu-cp110-comphy.c | 16 ++++++++--------
 2 files changed, 12 insertions(+), 12 deletions(-)

diff --git a/drivers/phy/marvell/phy-mvebu-a3700-comphy.c b/drivers/phy/marvell/phy-mvebu-a3700-comphy.c
index d19f0fa9ba7c..96bbe6acf854 100644
--- a/drivers/phy/marvell/phy-mvebu-a3700-comphy.c
+++ b/drivers/phy/marvell/phy-mvebu-a3700-comphy.c
@@ -244,7 +244,7 @@ struct mvebu_a3700_comphy_conf {
 
 static const struct mvebu_a3700_comphy_conf mvebu_a3700_comphy_modes[] = {
 	/* lane 0 */
-	MVEBU_A3700_COMPHY_CONF_GEN(0, PHY_MODE_USB_HOST_SS),
+	MVEBU_A3700_COMPHY_CONF_GEN(0, PHY_MODE_USB_HOST),
 	MVEBU_A3700_COMPHY_CONF_ETH(0, PHY_INTERFACE_MODE_SGMII),
 	MVEBU_A3700_COMPHY_CONF_ETH(0, PHY_INTERFACE_MODE_1000BASEX),
 	MVEBU_A3700_COMPHY_CONF_ETH(0, PHY_INTERFACE_MODE_2500BASEX),
@@ -255,7 +255,7 @@ static const struct mvebu_a3700_comphy_conf mvebu_a3700_comphy_modes[] = {
 	MVEBU_A3700_COMPHY_CONF_ETH(1, PHY_INTERFACE_MODE_2500BASEX),
 	/* lane 2 */
 	MVEBU_A3700_COMPHY_CONF_GEN(2, PHY_MODE_SATA),
-	MVEBU_A3700_COMPHY_CONF_GEN(2, PHY_MODE_USB_HOST_SS),
+	MVEBU_A3700_COMPHY_CONF_GEN(2, PHY_MODE_USB_HOST),
 };
 
 struct mvebu_a3700_comphy_priv {
@@ -488,7 +488,7 @@ mvebu_a3700_comphy_set_phy_selector(struct mvebu_a3700_comphy_lane *lane)
 			goto error;
 		break;
 
-	case PHY_MODE_USB_HOST_SS:
+	case PHY_MODE_USB_HOST:
 		if (lane->id == 2)
 			set = COMPHY_SELECTOR_USB3_PHY_SEL_BIT;
 		else if (lane->id == 0)
@@ -1165,7 +1165,7 @@ static int mvebu_a3700_comphy_power_on(struct phy *phy)
 	}
 
 	switch (lane->mode) {
-	case PHY_MODE_USB_HOST_SS:
+	case PHY_MODE_USB_HOST:
 		dev_dbg(lane->dev, "set lane %d to USB3 host mode\n", lane->id);
 		return mvebu_a3700_comphy_usb3_power_on(lane);
 	case PHY_MODE_SATA:
diff --git a/drivers/phy/marvell/phy-mvebu-cp110-comphy.c b/drivers/phy/marvell/phy-mvebu-cp110-comphy.c
index 71f9c14fb50d..401644baeac3 100644
--- a/drivers/phy/marvell/phy-mvebu-cp110-comphy.c
+++ b/drivers/phy/marvell/phy-mvebu-cp110-comphy.c
@@ -212,8 +212,8 @@ static const struct mvebu_comphy_conf mvebu_comphy_cp110_modes[] = {
 	ETH_CONF(0, 1, PHY_INTERFACE_MODE_2500BASEX, 0x1, COMPHY_FW_MODE_2500BASEX),
 	GEN_CONF(0, 1, PHY_MODE_SATA, COMPHY_FW_MODE_SATA),
 	/* lane 1 */
-	GEN_CONF(1, 0, PHY_MODE_USB_HOST_SS, COMPHY_FW_MODE_USB3H),
-	GEN_CONF(1, 0, PHY_MODE_USB_DEVICE_SS, COMPHY_FW_MODE_USB3D),
+	GEN_CONF(1, 0, PHY_MODE_USB_HOST, COMPHY_FW_MODE_USB3H),
+	GEN_CONF(1, 0, PHY_MODE_USB_DEVICE, COMPHY_FW_MODE_USB3D),
 	GEN_CONF(1, 0, PHY_MODE_SATA, COMPHY_FW_MODE_SATA),
 	GEN_CONF(1, 0, PHY_MODE_PCIE, COMPHY_FW_MODE_PCIE),
 	ETH_CONF(1, 2, PHY_INTERFACE_MODE_SGMII, 0x1, COMPHY_FW_MODE_SGMII),
@@ -224,7 +224,7 @@ static const struct mvebu_comphy_conf mvebu_comphy_cp110_modes[] = {
 	ETH_CONF(2, 0, PHY_INTERFACE_MODE_RXAUI, 0x1, COMPHY_FW_MODE_RXAUI),
 	ETH_CONF(2, 0, PHY_INTERFACE_MODE_5GBASER, 0x1, COMPHY_FW_MODE_XFI),
 	ETH_CONF(2, 0, PHY_INTERFACE_MODE_10GBASER, 0x1, COMPHY_FW_MODE_XFI),
-	GEN_CONF(2, 0, PHY_MODE_USB_HOST_SS, COMPHY_FW_MODE_USB3H),
+	GEN_CONF(2, 0, PHY_MODE_USB_HOST, COMPHY_FW_MODE_USB3H),
 	GEN_CONF(2, 0, PHY_MODE_SATA, COMPHY_FW_MODE_SATA),
 	GEN_CONF(2, 0, PHY_MODE_PCIE, COMPHY_FW_MODE_PCIE),
 	/* lane 3 */
@@ -232,7 +232,7 @@ static const struct mvebu_comphy_conf mvebu_comphy_cp110_modes[] = {
 	ETH_CONF(3, 1, PHY_INTERFACE_MODE_SGMII, 0x2, COMPHY_FW_MODE_SGMII),
 	ETH_CONF(3, 1, PHY_INTERFACE_MODE_2500BASEX, 0x2, COMPHY_FW_MODE_2500BASEX),
 	ETH_CONF(3, 1, PHY_INTERFACE_MODE_RXAUI, 0x1, COMPHY_FW_MODE_RXAUI),
-	GEN_CONF(3, 1, PHY_MODE_USB_HOST_SS, COMPHY_FW_MODE_USB3H),
+	GEN_CONF(3, 1, PHY_MODE_USB_HOST, COMPHY_FW_MODE_USB3H),
 	GEN_CONF(3, 1, PHY_MODE_SATA, COMPHY_FW_MODE_SATA),
 	/* lane 4 */
 	ETH_CONF(4, 0, PHY_INTERFACE_MODE_SGMII, 0x2, COMPHY_FW_MODE_SGMII),
@@ -240,8 +240,8 @@ static const struct mvebu_comphy_conf mvebu_comphy_cp110_modes[] = {
 	ETH_CONF(4, 0, PHY_INTERFACE_MODE_5GBASER, 0x2, COMPHY_FW_MODE_XFI),
 	ETH_CONF(4, 0, PHY_INTERFACE_MODE_10GBASER, 0x2, COMPHY_FW_MODE_XFI),
 	ETH_CONF(4, 0, PHY_INTERFACE_MODE_RXAUI, 0x2, COMPHY_FW_MODE_RXAUI),
-	GEN_CONF(4, 0, PHY_MODE_USB_DEVICE_SS, COMPHY_FW_MODE_USB3D),
-	GEN_CONF(4, 1, PHY_MODE_USB_HOST_SS, COMPHY_FW_MODE_USB3H),
+	GEN_CONF(4, 0, PHY_MODE_USB_DEVICE, COMPHY_FW_MODE_USB3D),
+	GEN_CONF(4, 1, PHY_MODE_USB_HOST, COMPHY_FW_MODE_USB3H),
 	GEN_CONF(4, 1, PHY_MODE_PCIE, COMPHY_FW_MODE_PCIE),
 	ETH_CONF(4, 1, PHY_INTERFACE_MODE_SGMII, 0x1, COMPHY_FW_MODE_SGMII),
 	ETH_CONF(4, 1, PHY_INTERFACE_MODE_2500BASEX, 0x1, COMPHY_FW_MODE_2500BASEX),
@@ -812,8 +812,8 @@ static int mvebu_comphy_power_on(struct phy *phy)
 		}
 		fw_param = COMPHY_FW_PARAM_ETH(fw_mode, lane->port, fw_speed);
 		break;
-	case PHY_MODE_USB_HOST_SS:
-	case PHY_MODE_USB_DEVICE_SS:
+	case PHY_MODE_USB_HOST:
+	case PHY_MODE_USB_DEVICE:
 		dev_dbg(priv->dev, "set lane %d to USB3 mode\n", lane->id);
 		fw_param = COMPHY_FW_PARAM(fw_mode, lane->port);
 		break;

---
base-commit: 495f98f8dc61da7c5d9ad11ac7d07ee2cd2154cc
change-id: 20261206-marvell-comphy-phy-modify-73f4fb09c75b

Best regards,
--  
Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy

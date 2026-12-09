Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E11A606A682
	for <linux-phy@archiver.kernel.org>; Wed,  9 Dec 2026 11:44:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Q3lIb4yQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eCH6FGxa;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Iq9a7PAN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=caM+c4zD+rXPfudsmhuDgRfJ4FiuxehY8dS5KuzgCoM=; b=Q3lIb4yQ0gNF23B/AtS9D25PTb
	k1LABY1qEoYvWkDCR7MxpHUkweY0YNM4+so16iLRCkzEoALGFvb7ntWtk+2UCFlnSGYLkSfFRXQsX
	FFkDVYx+xhBiKGj+H8JxB6H3eVtyJeAHsSp04o0wEFFHIivbYxx0EX7wN43BR6oF2V6Tj1EesjXZT
	z2Eh8ZwwBLeLZ7lS4+lKtHBP7M2eMNyVSt3TELh5fe6lUdl2dTa4K/hK03i3wtAXFSpgY3MOyBPNs
	dnB6mrrKjMYSE0f0um7GDMez9rlJEsGiX6deGaHrhe/rwansn8/3kPToywFvdP0UbfU3JigBIhfXZ
	/ZH8aOCQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbG69-0000000Btqp-05Wu;
	Wed, 09 Dec 2026 11:44:37 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbG65-0000000Btp5-3WQR
	for linux-phy@lists.infradead.org;
	Wed, 09 Dec 2026 11:44:35 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASMs81498685
	for <linux-phy@lists.infradead.org>; Wed, 9 Dec 2026 11:44:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mP7ieJ9GRMLJZeVwJaNTyBlqnkyZ/iCS8s52fufzs0o=; b=eCH6FGxaHCRzALMG
	1kkd8E3Ff5vFFNbymjsiG1vHulwObd17eDKTvc2Vf8dzvHmyGDXtHmv22IwWGrj6
	oWjhkmfkLw3AJK5MIfR+fuK4dWk8/y1kS4VkP7905rBw/3epHjhRKucOpGeVoMhu
	5mwinCwWpoPVMoG5NsLDwdQ83aXpa3coWn5cOSd2UL/1kYNHv21m+ljVPBE/L4xz
	uoW+A9yHrTm/5PwRnZYk//jj/hmAGgLQXD18kC+xTf6NucB7IHbqwldxnMuEcc7z
	eDComi86jAtH2WA3YpMlnJSCixp7OZEEetn0AY8V+fWgSqQk5gdwcCoGNhR7Db5R
	V8p7rw==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqh1bcve-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 09 Dec 2026 11:44:32 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f02305c383so162641e0c.2
        for <linux-phy@lists.infradead.org>; Wed, 09 Dec 2026 03:44:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796816672; x=1797421472; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mP7ieJ9GRMLJZeVwJaNTyBlqnkyZ/iCS8s52fufzs0o=;
        b=Iq9a7PANMVW03HT9er+6Ytg6o69UmI4CBZB1QRzxWxECIKjwOyzbQtAynuruVqcdSt
         FcrvAYiIQfgdsq0LZpnUor7hfmB5hfE3dqNP1Nur2IXLop8bbdZOdHKLPgcj7A7DAPaJ
         q+HmrCDbAhUyGZ5SBVb7vHc6OgucsGfnkTYNKzqCTHtbrcsoqXADQtx8AfO1fXWeNAyw
         xXYXsRpfUkPWxcptcljA6BHvg+nuHCoIDJWPw6r2+rLcOFBm3sVOn0SRtJ/iFX4BDr9c
         vW1LkiQRjoZwLLXpRPkrKvcxHtt9yLmVlNB5oig+NjfmucjT0o7fnMIiSe6wnNheBF0b
         CiMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796816672; x=1797421472;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mP7ieJ9GRMLJZeVwJaNTyBlqnkyZ/iCS8s52fufzs0o=;
        b=ya73tFrr1I4tX3vq7y3Z+J+IUVWZyuJ39/TnOnU+gS0gQ8ThyoLywBdvWg12FIAzRR
         IJ3DZTBXcUHybPJNSKkiaqR2RLmEQPc7yW+XKWN6PtYORZgF39j2ifCvw/kJjFO1YK2L
         LTyFrnj1FOVoQVA5fLayWAUqVcH9cQ/QCjQBBYLzXdBHCx0werX2FRcUXFv+mn/iYP+k
         U3vxZ3K+CAMI16y2QHbeX3nZ50nGHrfCaupEMnFIqZczXqaJv4ThPyEcge4IIHrDVvnp
         fI4mjlkw5IfvrrbAP231WGCGm/1tnogwOrTaLoSmiOTWI6rzzP+Whn4LXyqMiKq8vjPJ
         Q3Ug==
X-Forwarded-Encrypted: i=1; AL+hErG0p4yKK1M9JTDzLyWkDaG3AyIE+uWhC+cxLcF5aC2gGk4SKHlYDJvUmQGXIsf3JxscCcD5wpzU7H4=@lists.infradead.org
X-Gm-Message-State: AB4q+uFkbP3zQ+WMWwLQT7fqsbYoafeYZmXC50Hyh6SYdNpivnEpOcex
	AVhO4xrohBciAiol44Z5yaQzJD/8un4eBVgUi0x3W1aRYivNQ64N2xaVDer1/wg5PPAOWNfzkp6
	IBe5peUlKdE7HiedPUtq5pYqoblS2bbt1ffKer/TxBR6XXNs/FiInjXBt3Wlxpfk6iDUD
X-Gm-Gg: AZFdTZf4yyb/m7r7PIBGQFYlu5ohDh1E5evBp5nVKc0LB3Of4LkcVNj31xpYO0tMcaS
	Ckkn5CbbGSmMk9w295EKTD9MEhzyQ/BmtFcdub3Y2n6uf7fiphv8fV9vf+kmZkS0h9Y456IPy0h
	QHCmXyw6WqHlPy3LEWkYh8IjhWFVIAuBlPJBuQ0+mtVkKArtKwaQn6WO0VZHEEfi/NWhrQn3N3b
	fqYNhoqF2H2hFL90QvsFYp6ZvOf0R/SqeeeRRQWIvgQ+RRKJ687ePQuQTBBN6Rf+oYvN+0Q9FhN
	b/S0twvwcmD2Nxb/shFtfPJlfSVAcyYNAoa1sSvo+9xvOGBGxl1PRyT3m8C1URIWT7Zmj74Iaed
	o0sPftFMXqOY6UnTUK2+vsiR+1e3MCyzvl1qBxmTJte0ctO2Kv25XxkA=
X-Received: by 2002:a05:6102:a255:b0:7c3:3890:6076 with SMTP id ada2fe7eead31-7db48f3ae91mr591939137.6.1796816672103;
        Wed, 09 Dec 2026 03:44:32 -0800 (PST)
X-Received: by 2002:a05:6102:a255:b0:7c3:3890:6076 with SMTP id ada2fe7eead31-7db48f3ae91mr591924137.6.1796816671382;
        Wed, 09 Dec 2026 03:44:31 -0800 (PST)
Received: from [127.0.1.1] ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298aa84fsm5721920f8f.45.2026.12.09.03.44.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:44:30 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 13:44:20 +0200
Subject: [PATCH 1/3] phy: qcom: qmp-combo: Keep the PHY mode when changing
 the orientation
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261209-phy-qcom-qmp-combo-orientation-mode-with-dp-v1-1-b2df06ac46f1@oss.qualcomm.com>
References: <20261209-phy-qcom-qmp-combo-orientation-mode-with-dp-v1-0-b2df06ac46f1@oss.qualcomm.com>
In-Reply-To: <20261209-phy-qcom-qmp-combo-orientation-mode-with-dp-v1-0-b2df06ac46f1@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Johan Hovold <johan+linaro@kernel.org>,
        Bjorn Andersson <quic_bjorande@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2486;
 i=abel.vesa@oss.qualcomm.com; h=from:subject:message-id;
 bh=hLeHApcqKuc0qSYcOD5fCH21bZ8qgR9QcfR6DVLcxjc=;
 b=owEBbQKS/ZANAwAKARtfRMkAlRVWAcsmYgBrGT8Y0/UAWxCEaGUQ8D/lt925/q0ipeUv9qGZT
 u1JaVwO+myJAjMEAAEKAB0WIQRO8+4RTnqPKsqn0bgbX0TJAJUVVgUCaxk/GAAKCRAbX0TJAJUV
 Vv2ID/9HQHmP8F1MeS+2aXQHINpRwQJct6Ij1YyZsm0XrgkpSE9Yg6D3Rgpwoo3VtwnDDFX8u82
 MZREQjyNz8SSSwha2h7LaY36nAqGvTZA5eVN/m7RYgTq9f/R0btTSN0NQ6zOJRChD8bM5XpSmpO
 m8lth4VbcaUduELbx/BPqb7GotFFZC1bdwsoLhskpOix8n0DH/XCQ9d/Qx1VrcCBX3sBnNUrJ3M
 y78IKxcVKKs9/78dvpWb2BCSMUuUkn6+qSjIWh1rfXI3jreG3YGX7IXPfltRX+jI8u0sX2ZSrCh
 TTly50/IB8oCQsgtlydMQzUivSNUWX3rz7UT623+mHv/XMgGl+WRZEArGZSRpYordJlenKsxf+0
 s8nnCV7gMt2YwX6oh5T2pRignBtHO/nHy3BQCmPUeaR8nGsknVwOWu2GQu+IJ7HNCUVbEfF3GBR
 cPyOvyXjaw4SCOw4MyEAv00uVYS4hTtlBclPPe+oVgxi/cyY9tpty7z6pOzLE9Gw3Mn8cDYBFfE
 GARVrGTLY67mRUXJzix6IwcXAS4N3bhE1UlHsSGAXYoU5daLxwNHaCTc4OLqKBnYPNXvsQ6okY0
 o4kxYClXHzuuSc74yn2Kst/FAcZOzwd8WrPOgC+/c4UjyP0tVfnO+meE3EBudTCYth7ZKLG0BqR
 EsjgFFJI1mRJVsg==
X-Developer-Key: i=abel.vesa@oss.qualcomm.com; a=openpgp;
 fpr=6AFF162D57F4223A8770EF5AF7BF214136F41FAE
X-Proofpoint-ORIG-GUID: 58jODt4qA_5LF4ZEhQ8VaACN1PW44AmI
X-Authority-Analysis: v=2.4 cv=Wc2Z+EhX c=1 sm=1 tr=0 ts=6b193f20 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=EDml-Tf4yhR4D_yRPCwA:9 a=QEXdDO2ut3YA:10
 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0MyBTYWx0ZWRfXwlSYQEG+UeM4
 JYbPQt3p9A+kkGxsAKHaikc26yD7/8THkL1VvdGiG1Vwc3TF07zmnByQZqYEqR1V8undQUWAllO
 QSs8cyUF1etCEbq1zANfc1/DBu0Ty8hTGod09+WDEta0r+yge2NZ/wipacqrDAA7Pj8Vg2CfXDn
 BBfCYaxJKAk/M36ta/dXRdituODDcT523iNo4fC1IrVbw+Rnk4+HUI3SCJseC3rZcNE7gdoNasC
 +yc99oRXACYkU2oNiIiT56l/haaYTIr1zMZ/Sw1sZ7XbZ1Ra3f/D+0bjP/c3i15HVwCUBlg/5U+
 h7jmWyr7NYeCdgTCF83zwr/qQF7FhedzggTDNYBqXqk4ohXgePMreuKAZcSTNb9rlynuE6kTOuE
 VJs9sMRK+H60SBf6TmfD0fbUhNceyyxnyJyz9RfyqR6hWR9OJyKqirEczU4pFw341MB/+uNK6cA
 NStqSX1FFvrj17fdm+g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0MyBTYWx0ZWRfX85eoxCAgkBEy
 9h3ak64RjewKtF/Xilx9irmlGXeHwj+aIiVrlu0lz7tPi2Q2ZNS4y3RxpKB6SU7qbE9yFec1+mk
 Ci/LxmMq6gJfssNTmmC6EsOGYk/9r4o=
X-Proofpoint-GUID: 58jODt4qA_5LF4ZEhQ8VaACN1PW44AmI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 phishscore=0 adultscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090043
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_034433_998686_FFE2F7B4 
X-CRM114-Status: GOOD (  18.65  )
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

An orientation change reinitialises the QMPPHY and then powers the USB
PCS back on whenever USB is initialised, whatever the QMPPHY mode is.

In QMPPHY_MODE_DP_ONLY all four lanes carry DP and qmp_combo_com_init()
only enables DP mode in the DP_COM block, so the USB PCS does not come
up and the orientation change logs:

  qcom-qmp-combo-phy fda000.phy: phy initialization timed-out

qmp_combo_reconfigure_phy() already does the same power down and power
up sequence for a mode switch, and gets this right: it leaves the USB
PCS alone in DP-only mode and only reinitialises the DP AUX in the modes
that have DP. Use it for an orientation change too, with the current
mode, instead of open-coding the sequence.

Like for a mode switch, the DP PHY is now powered down before the common
block is taken down.

Fixes: 896277138c13 ("phy: qcom: qmp-combo: register a typec mux to change the QMPPHY_MODE")
Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 18 ++++++------------
 1 file changed, 6 insertions(+), 12 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index 3acf28c7d7b2..8b4dbc4ff1dd 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -5081,7 +5081,6 @@ static int qmp_combo_typec_switch_set(struct typec_switch_dev *sw,
 				      enum typec_orientation orientation)
 {
 	struct qmp_combo *qmp = typec_switch_get_drvdata(sw);
-	const struct qmp_phy_cfg *cfg = qmp->cfg;
 
 	if (qmp->qmpphy_mode == QMPPHY_MODE_USB4) {
 		/* QMPPHY has no orientation handling in USB4 mode, don't cache the setting */
@@ -5095,17 +5094,12 @@ static int qmp_combo_typec_switch_set(struct typec_switch_dev *sw,
 	guard(mutex)(&qmp->phy_mutex);
 	qmp->orientation = orientation;
 
-	if (qmp->init_count) {
-		if (qmp->usb_init_count || qmp->usb4_init_count)
-			qmp_combo_usb_power_off(qmp->usb_phy);
-		qmp_combo_com_exit(qmp, true);
-
-		qmp_combo_com_init(qmp, true);
-		if (qmp->usb_init_count || qmp->usb4_init_count)
-			qmp_combo_usb_power_on(qmp->usb_phy);
-		if (qmp->dp_init_count)
-			cfg->dp_aux_init(qmp);
-	}
+	/*
+	 * Reprogram the PHY in its current mode, so that the USB PCS is not
+	 * brought up while all the lanes are routed to DP.
+	 */
+	if (qmp->init_count)
+		qmp_combo_reconfigure_phy(qmp, qmp->qmpphy_mode);
 
 	return 0;
 }

-- 
2.54.0


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy

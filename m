Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06475606A68C
	for <linux-phy@archiver.kernel.org>; Mon, 21 Dec 2026 07:54:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PWdEWt48;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=eEl/yzn0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tk6Drg1G;
	dkim=neutral header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WfJq+CVO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XBDTR5koVeE9ONkDuedc4biVLqn8CBINTCgcV5jeNJU=; b=PWdEWt48hyBCgXkHcwq/pTXnhG
	glXoaSa5yMCAKnX79ZebdNUueZVV0rB5/AWzAaJKZLctQJKQ2hl+VfMy9mW9Ml+v8F/NIktOMUFwl
	5Y5+zxRqNsABDHDVCRGycv3REg+iPcZA30Ml3pvQX6MCMrVW2FSXY7kbhLyaaJpMRXjfJ4O7yuW0B
	LbtEktYFl+4/++6goSEltAoB3PMBx23fAnvF9Agw8X0St1FTiAEgbr9iKCtd4GjZ7zy71aQtO/eXD
	D1jyFu0SVzSB7lYj4/I9nZRwODDc/1a5kh5iOp/76zMzEwfrq96y2eDSxs7OleEqrujHlLPBfMxE7
	5AS4sRUA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYDb-00000007OaN-3DCf;
	Mon, 21 Dec 2026 07:54:03 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYDa-00000007OZl-1zNs
	for linux-phy@bombadil.infradead.org;
	Mon, 21 Dec 2026 07:54:02 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=0xDYdAd7wcd2ARbZuTMsQfcIA0MurKbuzgWEpZibykg=; b=eEl/yzn0D/yOKDZgLNzITtiIT+
	wMareTceZqf0XoSOOyLtlbjmduG0ny6icUdAxFMnyys9703AfEeMvySkAesO+8fXeUQKt6lVNiNcT
	j5Mz68LrI8vQLI1bqzFt8++O1zO8EdEricqN9EHUeThqGxv+NAMX7fF7Bq3CGOVIXcscVLrRFjhoV
	zjnaZW6uA2nJqhvLS0xvE/OBC/m/yV0P3+3w5CjJaxjoesSfyMg03mqc8ZKgO+0ZXv7c8C8i/VGKC
	W7b/CA15CjhOa6L/2dtNtnIUjYS3dqZzVoTJABbys6BsSJx680ppsVp8n4Eadek65AZbEjGIvSNIc
	/yssmFcg==;
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfYDX-0000000AG7c-0myR
	for linux-phy@lists.infradead.org;
	Mon, 21 Dec 2026 07:54:01 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7pQQ64038408
	for <linux-phy@lists.infradead.org>; Mon, 21 Dec 2026 07:53:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0xDYdAd7wcd2ARbZuTMsQfcIA0MurKbuzgWEpZibykg=; b=Tk6Drg1GN1PxVczd
	27dsMboQs4M0qWHc0ohQsY1M/pbBL44i3hbwor7pPKWdXbVP3EITUQRkwb4KB6wx
	Qx3tsYNbS7btq5KyqHWfE9ezzWHU7QcMYBWd4E8om5ER0Ze3KDPSbFtqKgCljNsa
	ocwby2KN9AVoko49xXFgHzjXCJUc9H65K9aLWcx7y9jeJWg7R/XyPM2xLiERvo/M
	oSFrtgSw2RXW85RwGz4Xqs9KK9nhjXdb5NeHYRKJJc7HEzQ7147h8TJ148hyuPIR
	dSM3xKRpoe3z7gyX9DHWlEKR4P9v0P3OFQwfMnRii89xXaAvQPKpQvONExj3PE/x
	TxxWKA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk3k535k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Mon, 21 Dec 2026 07:53:57 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b57ee0749fso3803028a91.1
        for <linux-phy@lists.infradead.org>; Sun, 20 Dec 2026 23:53:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797839636; x=1798444436; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0xDYdAd7wcd2ARbZuTMsQfcIA0MurKbuzgWEpZibykg=;
        b=WfJq+CVOKbwlm7LCP0QKp+C0EGM+s2P3q3Qiy/W2PrzUxj4T7MfdBlAUJRrMD/1t1f
         RiwOe0q9UJ+RyLUdSiJxPhl2Gzs4d1pix8qvA8SlJT5w2tjrfPzkEpZwtdpXyLbCzYzW
         /534kDd+JdxS9BeHbOCvc6OAuXLIIaI6iMS6rs+oOCMfg+Off6zyiOfGPeKm5i+N2bdH
         i7IT2TZZjCUtw9OhxNLjCozaZ5C+1S0chfUGnoLUgkz4VBjR1jo0sGSie47QArtcB8Hf
         fKTzoogfdgksZwpaMnI8NAbuGCqMgtu8oy1+Ybvsv7ttJeo5GYaa47sBFu2R3ODKBYgT
         S0OA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839636; x=1798444436;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0xDYdAd7wcd2ARbZuTMsQfcIA0MurKbuzgWEpZibykg=;
        b=KnUkaV6dlKJyPh+rMBCEwn3Opse9rvxViQ/WtO+DMHHJomiNDA8TIMQPRdH0fGHZL1
         s8Bu8cjl1mTNlPyl9j70xcWs39S5szE45Ab+P4ekk9UOhSx9G38zVj9JQTfFjcwdykOa
         1zsqW+Af8oVXSwhSnxBij7VrBf+LO5VEFsUyFTaHBHqH1dMU6KKTQnviWl7hMENvlMVp
         wbNbkOgPMzny85/fvm9ko6DbSRErQj7nVkUAViXmZE4UFhCnDqyVVpEjky/yVqkUcbtg
         VTibTmiSHoakz/r+AgYDh/Aql5QPDQq4bJ7QXjRSC4UAFeVMRs13rhGlEf0LbiCNnqRK
         5kZA==
X-Forwarded-Encrypted: i=1; AL+hErHkihX5rPpUQ4S4xS6sAcUM5h7+hl4VU9p80YHIVn8dG2XYGjFJycU90j/XHbJxHngaElJ4CNo5uNM=@lists.infradead.org
X-Gm-Message-State: AB4q+uGJ++5SWL/CDOgHAbCAfQZX2X21T757LAmNFkvNZ3zAaF9dB8gb
	qs4wRI0T+3/52/ddAVvESfVuqPt4s28OK/9Ja4+5f3ET9J50it5zrbiE1qdD9anzuI/6uiHzgiT
	3l6iNTSwUUpYJ91zJ4Dka6x2xWi9Emd7x+7xf9UkVvImA7WCLRYtybE/2JrEUXl2ihZnL
X-Gm-Gg: AZFdTZeoDxfaWKq04GOyRyK3FLSeaKsXVQwVMMjRolnn1pEvjHgjPo1EZCbj19BeGbL
	jI2ZvWbIT9UC3EAu1raVYsGi2nQr/kSo3qH6NvNshc3BPzLEvdwgEZwnrghkmTaACWxEiDtBm9R
	jxHKFm87zLBUiZtt3Tgk5or6ZRzscZ1lrcqxM6EZBZbuEsmuLBOMJgLn5IzfWB8fa1KrJylTBN1
	fgNfrHZ5LmK86Rn27FkfuSfs2dompKsvFY2QtxFEAkPUcva2vH2HVuZtCtgF0WcyZYebTyWJyWq
	CzTBNN7lfT8kD4mNhJ+24Gl3pMugua7Lfo6+1JDWY0LnH/XZtbMWRktaceixpMBvisbjvDlbVo+
	helZJxPLFbXiR6/Vr64t01OBY8oQlLHGhFmveK3KyjpSOIWkujmh/lFSivH4UlIj2pQPn97zz59
	jQj35gAt4I91uKeAAs
X-Received: by 2002:a17:90a:e7c5:b0:3b0:9cc6:62c1 with SMTP id 98e67ed59e1d1-3b9b6a7afdemr5150913a91.63.1797839635282;
        Sun, 20 Dec 2026 23:53:55 -0800 (PST)
X-Received: by 2002:a17:90a:e7c5:b0:3b0:9cc6:62c1 with SMTP id 98e67ed59e1d1-3b9b6a7afdemr5150896a91.63.1797839634805;
        Sun, 20 Dec 2026 23:53:54 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b0932a87sm10137486a91.16.2026.12.20.23.53.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:53:54 -0800 (PST)
From: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 15:53:16 +0800
Subject: [PATCH v2 3/3] phy: qcom: sgmii-eth-scmi: add SA8797P support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261221-qcom-sgmii-scmi-sa8797p-v2-3-f018169fd1ae@oss.qualcomm.com>
References: <20261221-qcom-sgmii-scmi-sa8797p-v2-0-f018169fd1ae@oss.qualcomm.com>
In-Reply-To: <20261221-qcom-sgmii-scmi-sa8797p-v2-0-f018169fd1ae@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        bartosz.golaszewski@oss.qualcomm.com,
        sagar.cheluvegowda@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
        hongmei.xu@oss.qualcomm.com, Jichao Zhu <jichao.zhu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797839616; l=5356;
 i=jichao.zhu@oss.qualcomm.com; s=20261021; h=from:subject:message-id;
 bh=v+lEA6KgQCVoYbbLgJj1NXDIRzrvZIyoktOYnGgnumI=;
 b=a8jsgyCJNUozU821v0A+DaUSXBAcG55cdRhpobFBpevIhzGLzNzM9LI4t8gY+IU+R89yOcVUd
 KzVDUr3tN/aBTQU87E9LNIAo6YePUchxGg7pGoWSxQigUwkF/LO9ed8
X-Developer-Key: i=jichao.zhu@oss.qualcomm.com; a=ed25519;
 pk=1s8jEyvQad1T6Qyynddcck8l8aRFphzV1wjxMOmG4NE=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyMiBTYWx0ZWRfX6NdgZ1it/99W
 GRzGCQ0Y8958dDP17cGgqUVufGEfvWD9lC/DlGPB0sjSOExNlL25B64CA3m77yJZUU3hifgzJmb
 A0iBFwU3XrkJkH0ce8jlNvb+lK3rnEc=
X-Authority-Analysis: v=2.4 cv=c7Q+0h9l c=1 sm=1 tr=0 ts=6b28db15 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=q3DNzBO8ZRoM_QPTYHkA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: 5ZLfo0qGRwBjzyARyQRjiVs0bxMAUVf8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyMiBTYWx0ZWRfX2PyBOdnSTQUn
 veMBtCh+L5G+nX1DMEljW2u/DH7ikRBHGhGyiRFHYYi62KfBcYo4jYBShJzW1+d4Yp3wjPiJoX4
 cftUuEObagODJSTeipkAnIP6oL574p0HsJ5arvRSXDbrQj5IWGaLh8x7lyoLmUWwvs+qIKg4J9q
 R8RKllkrItZCFHB/5sBIWpZzcTg2VBEEihaipqNgctZJCo72RoeUS/lj/IRj6pjjSoP9mj34SZv
 duXecC/AkXj6IOeAgBGHkEjnR26pnzuympLb5LCcP2Nil3OC4bLVrv2p93Oxx9nQYLw5rHZVigL
 OpfL7aD57QHtrCBKGqsW3sEwtM9JfZu2pUn0JBk3T1+dyxSNk1yY3D4+CoUx9YOIH1giaOGcN/2
 WuV4YWVKTPw0pUvSlHBiAoazRi0MBZfd6iQm/yw22BiGtzzRILC9JHoPvL4GOali9hG3oK5NOPi
 EoMuPH9Vq6fhnOJBFJQ==
X-Proofpoint-GUID: 5ZLfo0qGRwBjzyARyQRjiVs0bxMAUVf8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210022
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_075359_791793_FF2D221C 
X-CRM114-Status: GOOD (  25.59  )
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SA8797P supports only 5GBASE-R, USXGMII and 10GBASE-R. It has two
SerDes performance domains: "serdes-5g" for 5GBASE-R and "serdes" for
USXGMII and 10GBASE-R. Add an SA8797P config with the two domain names
and its mode table.

set_mode() takes the domain from the mode table. Switching domains
while powered on is not supported and returns -EBUSY: on SA8797P the
SerDes connects to a fixed-link switch port or to a PHY with a single
host interface, so the mode does not cross domains at runtime.

USXGMII carries 10M to 10G over the same interface. The lane rate does
not change with the link speed, but the firmware scales its
interconnect bandwidth vote with the level, so the level has to follow
the link speed. set_mode() sets USXGMII to the highest level, 10000,
and the new set_speed() op then sets the level from the link speed in
Mbps. For other modes, set_speed() does nothing.

Signed-off-by: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c | 72 +++++++++++++++++++++++++-
 1 file changed, 71 insertions(+), 1 deletion(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c b/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c
index bd4ed0f896c6..d1263a2ad89e 100644
--- a/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c
+++ b/drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c
@@ -20,6 +20,7 @@
 
 /* Index into pds->pd_devs[], in power-domain-names order */
 #define PD_IDX_SERDES		0
+#define PD_IDX_5G_SERDES	1
 
 struct qcom_dwmac_sgmii_phy_scmi_mode {
 	phy_interface_t submode;
@@ -39,6 +40,7 @@ struct qcom_dwmac_sgmii_phy_scmi {
 	struct dev_pm_domain_list *pds;
 	unsigned int active_pd_idx;
 	unsigned int perf_state;
+	int submode;
 };
 
 static const struct qcom_dwmac_sgmii_phy_scmi_mode sa8255p_modes[] = {
@@ -53,6 +55,25 @@ static const struct qcom_dwmac_sgmii_phy_scmi_cfg sa8255p_cfg = {
 	.num_modes	= ARRAY_SIZE(sa8255p_modes),
 };
 
+static const char * const sa8797p_pd_names[] = {
+	"serdes",
+	"serdes-5g",
+};
+
+static const struct qcom_dwmac_sgmii_phy_scmi_mode sa8797p_modes[] = {
+	{ PHY_INTERFACE_MODE_5GBASER,	PD_IDX_5G_SERDES, SPEED_5000 },
+	/* Initial level, then set by set_speed() */
+	{ PHY_INTERFACE_MODE_USXGMII,	PD_IDX_SERDES,	  SPEED_10000 },
+	{ PHY_INTERFACE_MODE_10GBASER,	PD_IDX_SERDES,	  SPEED_10000 },
+};
+
+static const struct qcom_dwmac_sgmii_phy_scmi_cfg sa8797p_cfg = {
+	.pd_names	= sa8797p_pd_names,
+	.num_pds	= ARRAY_SIZE(sa8797p_pd_names),
+	.modes		= sa8797p_modes,
+	.num_modes	= ARRAY_SIZE(sa8797p_modes),
+};
+
 static int qcom_dwmac_sgmii_phy_scmi_power_on(struct phy *phy)
 {
 	struct qcom_dwmac_sgmii_phy_scmi *priv = phy_get_drvdata(phy);
@@ -157,6 +178,8 @@ static int qcom_dwmac_sgmii_phy_scmi_set_mode(struct phy *phy, enum phy_mode mod
 {
 	struct qcom_dwmac_sgmii_phy_scmi *priv = phy_get_drvdata(phy);
 	const struct qcom_dwmac_sgmii_phy_scmi_mode *m;
+	struct device *dev = phy->dev.parent;
+	int ret;
 
 	if (mode != PHY_MODE_ETHERNET)
 		return -EINVAL;
@@ -165,15 +188,61 @@ static int qcom_dwmac_sgmii_phy_scmi_set_mode(struct phy *phy, enum phy_mode mod
 	if (!m)
 		return -EINVAL;
 
+	/*
+	 * The SerDes is connected to a fixed-link switch port or to a PHY
+	 * using a single host interface, so the mode never has to move to
+	 * the other domain while powered on. Changing the mode within the
+	 * same domain is still allowed.
+	 */
+	if (m->pd_idx != priv->active_pd_idx && phy->power_count) {
+		dev_err(dev, "cannot change performance domain while powered on\n");
+		return -EBUSY;
+	}
+
 	priv->active_pd_idx = m->pd_idx;
 
-	return qcom_dwmac_sgmii_phy_scmi_apply_state(phy, m->level);
+	ret = qcom_dwmac_sgmii_phy_scmi_apply_state(phy, m->level);
+	if (ret)
+		return ret;
+
+	priv->submode = submode;
+
+	return 0;
+}
+
+static int qcom_dwmac_sgmii_phy_scmi_set_speed(struct phy *phy, int speed)
+{
+	struct qcom_dwmac_sgmii_phy_scmi *priv = phy_get_drvdata(phy);
+
+	/*
+	 * The USXGMII lane rate is the same for every link speed, but the
+	 * firmware scales its bandwidth vote with the level, so the level
+	 * follows the link speed. Other submodes keep the fixed level set
+	 * by set_mode().
+	 */
+	if (priv->submode != PHY_INTERFACE_MODE_USXGMII)
+		return 0;
+
+	switch (speed) {
+	case SPEED_10:
+	case SPEED_100:
+	case SPEED_1000:
+	case SPEED_2500:
+	case SPEED_5000:
+	case SPEED_10000:
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	return qcom_dwmac_sgmii_phy_scmi_apply_state(phy, speed);
 }
 
 static const struct phy_ops qcom_dwmac_sgmii_phy_scmi_ops = {
 	.power_on	= qcom_dwmac_sgmii_phy_scmi_power_on,
 	.power_off	= qcom_dwmac_sgmii_phy_scmi_power_off,
 	.set_mode	= qcom_dwmac_sgmii_phy_scmi_set_mode,
+	.set_speed	= qcom_dwmac_sgmii_phy_scmi_set_speed,
 	.validate	= qcom_dwmac_sgmii_phy_scmi_validate,
 	.owner		= THIS_MODULE,
 };
@@ -257,6 +326,7 @@ static int qcom_dwmac_sgmii_phy_scmi_probe(struct platform_device *pdev)
 
 static const struct of_device_id qcom_dwmac_sgmii_phy_scmi_of_match[] = {
 	{ .compatible = "qcom,sa8255p-dwmac-sgmii-phy", .data = &sa8255p_cfg },
+	{ .compatible = "qcom,sa8797p-dwmac-sgmii-phy", .data = &sa8797p_cfg },
 	{ }
 };
 MODULE_DEVICE_TABLE(of, qcom_dwmac_sgmii_phy_scmi_of_match);

-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy

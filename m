Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB02D606A687
	for <linux-phy@archiver.kernel.org>; Wed,  9 Dec 2026 11:44:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MXqd4xnH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bpO6WTi2;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cackeDCs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=D6ETVRRYYo/j3na0+d1mMnd6yhu+3uAHskDgEcJmMv8=; b=MXqd4xnHTuVmw9+l/1kPfn3EoR
	W9/nLOueoU3B5UWt46dSngWIEG1fcE7/b+xrU+TaL6gDbQ5E+UG/wnMZXAMvWMugIfQrgmmKu2mTr
	sixUp88VggeRRUOcnahWsa5Tqf3aMENL65Fm2rg1MZ2LVZOBpGC0m/uEAPPZUJIxKMZN7Zb8r/JnE
	lVQzIEnUEM4V1M1+E+sxvvMsfLz9wZnFWJTBhUHYjPd7D/5WPwY4ZV1y6HtKVLrkUIMbKNACAba8/
	f5IsvUU6856s4AVkdidWOnonun2WeDxO4xjnUWdGmy4Khi+yxFK4Ck36w8sKpSyPwQ5lHJJNrVzJS
	wBRBW4og==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbG6A-0000000Btry-1mJ5;
	Wed, 09 Dec 2026 11:44:38 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbG67-0000000Btq4-3oye
	for linux-phy@lists.infradead.org;
	Wed, 09 Dec 2026 11:44:37 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASVR13721481
	for <linux-phy@lists.infradead.org>; Wed, 9 Dec 2026 11:44:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kdwu/sNBtTbRZ8qB+sh1bu7elzGyPYXvhOY6ULSoS80=; b=bpO6WTi2RWcik2ZG
	UKkFgxCh4x+PI9+l9mAoaq6N7sTOLbPNqDqk3EymJZXenMTLt3OrtFJZ7ES27ATF
	ekrQgGlT+D11XIxA6zP6DRwMWf5jBsWsERTjmq/+YNgOjmklDxI1s0oLlAxB1NJN
	bIFGQv3PZhs7/4U+JCLnei8sQuI6pHvhsxV/moXvtM8dmOoPPR/w3GqYMjMweCMf
	K/cC1riNfEyBO+FvslpmAMBn1FNyfJBbd87FOz9jvwOS43zjQct3eHRC7j+4V3Jy
	xu8fnXJ8xBmAqVj0WJwM8SUuROshTbuoKL/GGWPaGGiJr56WRYHC2dC0RXihZ2W6
	2BAqHQ==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerf236jc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 09 Dec 2026 11:44:35 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7cc36b97a77so135782137.0
        for <linux-phy@lists.infradead.org>; Wed, 09 Dec 2026 03:44:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796816674; x=1797421474; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kdwu/sNBtTbRZ8qB+sh1bu7elzGyPYXvhOY6ULSoS80=;
        b=cackeDCsuaVkrj0/ZsHPnVL78O+r3rISM/trAQXzxJ5Oy/4HSwnzfpYjML3WrqzpBg
         LgwBf7NPvMD3mLBRDS2V5qmC4ZzXOPwnL3HyFT414KuEc96md9379xq3fjE8istCaT4A
         5ja9PJteazk1WCZyd60XSHd7j9CrF7GwKCP4rEeMfYsl3CK9dXVHfq/ULfLOjp3XDJMD
         s1L2nRjtG77AGgT6k2CVnBnJQQsPM3ztVD9WtP13cGsWsWHLMPsDjISdaTuY3zbbHI1q
         KujKlirGs+aqdTexSYQSxwSr7emwZQmNKZzSaWBFDIJuWnMLLfklR29DAq04Husl+Ays
         iUAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796816674; x=1797421474;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kdwu/sNBtTbRZ8qB+sh1bu7elzGyPYXvhOY6ULSoS80=;
        b=AvuJxDu3dpCFhRMLKQlM3CFAahgJBe7eY5WvbS9evYGDsE5ICTo1+Tfod6yG0FFopK
         31j57L4Xiibhh6xAwKYxDZKbbDQK8C8psGASuHgEfwXqgfvURZs/pvNxIba6Ktsf86G8
         rIirvV/+WcOs7LD+6zepNJrUpujFct/mkHWukcBLyuzbRYAeF1P92hBePZ61oHADXfRA
         O3RpP9Wonp48CgNwzqB2WS0/+junJU4DpjoXcLZrtGqPtFMaaiJA8/JaG8q7ghQl+LvK
         2v8qIGffG+W0F8y30h6pOBao3//KI517bU8MHuIW8RCFXnKLAIym4XqxEJXc2DDopWiO
         S32g==
X-Forwarded-Encrypted: i=1; AL+hErHpnRe6vzSEfovAi7AM7lF/rimkMzxj1bm6GnBw5ymxR6eYwDPW7t+ecYm+WrLjumLg4Ku7edY4864=@lists.infradead.org
X-Gm-Message-State: AB4q+uFahxCEqk2ueK1PCvGH9A7/o0vMCX6EDD+Nvvbq8QnIM3EBVfrW
	NQe8WGLK9NdUaF/srOQwZS0sCDVnkGK7adHo2USWfDvR+unGZF9l366DRlSkwj4FOfmmuJtQBk3
	c6Ytm04wBRpjPVqKRyrmbfnoHebB3FfeZCt2LZLAGPS0iQUfHEAD/WC2i/NyimxTjtvhQ
X-Gm-Gg: AZFdTZe+ciY3WpKEOHbT74T2sDo5c6IpmC54rdp09Sk7GpD5f4FrySnkLxZyMXxcc32
	DEKzOEk7+JZU55AXyms1z5Uu1HHhoZih7nKjc6NGE9TDoG3Ss/HHnDZjai2UVX41SEHtTbJZDbJ
	0Rj4GXuh/H+4mAbax/4fgSB5Un+ultPJrK61B7pY05DG5OE+ecpZeGOAw+8ybd6sOH9z6PUUJxC
	y7cLN4N6iY7xmwKFU3K1eHQ2DQo+seK3NeAzxgMBCDb3ntWZcVZ5xbcs3kPGT/aeQZ62vCbgkVj
	kfZQMy8E30UEog4/g5vuNSH+UYrizRAm4D8vAL24hA9ORKzZv1qGlZpjWiQ7bmpP3R5FAYpLpEu
	5pGpGCghTxf09pojBjLyi7WilQArcfgdplWx9eMuWqWvPdQ74laaWVhs=
X-Received: by 2002:a05:6102:3e84:b0:7b2:7490:fd75 with SMTP id ada2fe7eead31-7db48e9928bmr704549137.7.1796816673948;
        Wed, 09 Dec 2026 03:44:33 -0800 (PST)
X-Received: by 2002:a05:6102:3e84:b0:7b2:7490:fd75 with SMTP id ada2fe7eead31-7db48e9928bmr704545137.7.1796816673308;
        Wed, 09 Dec 2026 03:44:33 -0800 (PST)
Received: from [127.0.1.1] ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298aa84fsm5721920f8f.45.2026.12.09.03.44.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:44:32 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 13:44:21 +0200
Subject: [PATCH 2/3] phy: qcom: qmp-combo: Defer orientation changes while
 DP is powered on
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261209-phy-qcom-qmp-combo-orientation-mode-with-dp-v1-2-b2df06ac46f1@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5833;
 i=abel.vesa@oss.qualcomm.com; h=from:subject:message-id;
 bh=Mgu6w/8aQuD1gwQq6AkuH3iTYKCT3crvcosqCN8ya9Q=;
 b=owEBbQKS/ZANAwAKARtfRMkAlRVWAcsmYgBrGT8ZfsMJ+sZXGA3Y1OtoyVfCKKYOnBrGh9Pi/
 pqDQX5zqniJAjMEAAEKAB0WIQRO8+4RTnqPKsqn0bgbX0TJAJUVVgUCaxk/GQAKCRAbX0TJAJUV
 ViNxEACegKKjPqF9mFuiOOh1qxZY2hdWYxt9JORK53oeo2WF8ETaqVfVf/hksFQgIanXENzof2H
 STQHzhVrsCEoc/gkEU9VGkWiNVvkapj7HtvCxGJNk5EX+qBsZqaeqyZ/LX4p92SPxn8TJhrI8DS
 4dsnOxqS+0TuZtYkl8H/ceroPfEaewVZ5kpnYp/E+aX7qEoQjc8wOqy+eZpv5PMkVZcd5qdcL/G
 U7devOE/mYSByvcDXQJKvzn2iohr2tJJpzPqrZ5zRBJsP5iT58jr3LGIph0rnMgxhnjKHaFE17o
 AR+YEvvwGLHWe8car8ZQWHg2h/IyXvtWwl3ydc5hsIGmGmqV1qPC0flhHXo/ZcqlX9oSplZcJSg
 pKQD6Y/1bOavPTizMhFPPuL/ZcO36XqKFqd4Vyutu8ywj+8VNjzhfKs23EQSQpNKHNbzuzjRuJK
 iZoteSuOaH3n8VH1Yw87DDikEwN3fKzd4TVq0/mpUKAV83TENUy9sRqQSVY3noCjdqVJv9c89GC
 OIjOFshCkPjefzSDVnrAWJNM7nXZxX15ukHb6+UvgbjYAvK8jWaM0PWKrpKVwXDj2+77QVHiqxm
 emk6pOsojbaAD0m6pn2c/zw6WYI5VXoYL9zN7d1GYDrkQyI0nhEUNCAuiDVOlNwl4dIYCd/eJb7
 ajUQtJkkS6Qvj1w==
X-Developer-Key: i=abel.vesa@oss.qualcomm.com; a=openpgp;
 fpr=6AFF162D57F4223A8770EF5AF7BF214136F41FAE
X-Proofpoint-GUID: JP145y2WVPUEV5dSwWkD1x3yusCq9UPI
X-Authority-Analysis: v=2.4 cv=CdOdd7rl c=1 sm=1 tr=0 ts=6b193f23 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=nijO8ig0EUWHUFNOrSIA:9 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-ORIG-GUID: JP145y2WVPUEV5dSwWkD1x3yusCq9UPI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0MyBTYWx0ZWRfX30t0uzNvrNpW
 pR7Ot9r2OrqQAUc7h/VijI+p9MmMs9hbVX0r8hqwX8pKoASG3jZg42M1gn5d5nV+cvC9XZZecG1
 QlpH9pR0U9cVJfhxYwG++FYKoaRfpnieZFE5bui9i41H9sSp4XYK0PYBFLrc+2UL7+ngTwYPgrd
 tbtK87ldjKUKQ7wpxYyazWkJ89b2EBhSLpLSRSf+nsCE6oJf98H0P1DmmY4cv/Kb5Hy/0H62LA0
 aOhwrKz+ZYj1iifki/U6jVsGY97r7YrC97x6cp+v5FBZ9+RN7Wm/iMPXthWEsPTTc4yiCFeFpil
 Se5s9it9UUD0JZo+AqcxWwTnYx0YVK/xr+9eFSWispi/YWb8z3LBmU/9ZFB/snU3DCV7JIhM0Ky
 1fht4xwOAKzXMT4rYFU4jw9N/v4or47Kp6ws9OcY/COehBB36KG9aZX/UoJmJVCln9dSvBc0n2N
 PEoJ7IoyerhZaxfMmBw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0MyBTYWx0ZWRfX6PcdCmeuQtZG
 7GxJUoHSfeHIsTzdXF2k2GO/ursfDmIciA3IjchK1ZO1uAeB9DpWUsFjEc/iwG/kNstjdYGV9uT
 YYuQqYfC5DXOzmYE1Q7ZyhOsZg9KS2E=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 priorityscore=1501
 clxscore=1015 malwarescore=0 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090043
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_034435_974849_0A0389D3 
X-CRM114-Status: GOOD (  26.14  )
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

An orientation change reconfigures the whole QMPPHY: it powers off the
USB PHY, forces the common block down and back up, and reinitialises the
DP AUX. This also resets the DP PLL, which clocks a DP link that may
still be running.

That happens when a USB-C DP sink is unplugged and plugged back in the
other way around before the compositor has disabled the DP output: the
DP link and stream are still enabled, and the PHY gets reset underneath
them. On the Lenovo ThinkPad T14s Gen 7 (Glymur) the system then
resets, between 0.1 and 12 seconds later. The one capture that shows
what precedes the reset has TZ reporting a fatal error to the remote
processors right before it:

  qcom_q6v5_pas 32300000.remoteproc: fatal error received: sys_m_smsm.c:783:err fatal notification received from TZ
  qcom_q6v5_pas d00000.remoteproc: fatal error received: sys_m_smsm.c:512:TZ force stop

qmp_combo_typec_mux_set() already refuses to switch modes while the DP
PHY is powered on. Do the same for orientation changes, but remember the
new orientation and apply it once the DP PHY is powered off. Drop it if
the PHY got switched to USB4 in the meantime, as there is no orientation
handling in USB4 mode, and let a mode switch that reconfigures the PHY
before that take it along.

The DP controller also powers the PHY off and back on between link
training attempts, so the reconfiguration can happen there as well. That
is no different from an orientation or mode change arriving between the
two calls, which was already possible: the link clocks are off at that
point and qmp_combo_dp_power_on() programs the DP serdes, TX and PHY
registers from scratch.

While at it, take phy_mutex before looking at the PHY mode in
qmp_combo_typec_switch_set().

Fixes: 2851117f8f42 ("phy: qcom-qmp-combo: Introduce orientation switching")
Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 57 +++++++++++++++++++++++++++++--
 1 file changed, 55 insertions(+), 2 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index 8b4dbc4ff1dd..745d2c9810cf 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -2653,6 +2653,9 @@ struct qmp_combo {
 	enum typec_orientation orientation;
 
 	struct typec_mux_dev *mux;
+
+	/* Requested while DP was powered on, applied when it is powered off */
+	enum typec_orientation pending_orientation;
 };
 
 static void qmp_v3_dp_aux_init(struct qmp_combo *qmp);
@@ -4313,6 +4316,8 @@ static int qmp_combo_dp_power_on(struct phy *phy)
 	return 0;
 }
 
+static int qmp_combo_reconfigure_phy(struct qmp_combo *qmp, enum qmpphy_mode new_mode);
+
 static int qmp_combo_dp_power_off(struct phy *phy)
 {
 	struct qmp_combo *qmp = phy_get_drvdata(phy);
@@ -4324,6 +4329,22 @@ static int qmp_combo_dp_power_off(struct phy *phy)
 
 	qmp->dp_powered_on = false;
 
+	/*
+	 * Apply an orientation change that came in while DP was running,
+	 * unless the PHY got switched to USB4 meanwhile, which has no
+	 * orientation handling and must not be reset under the USB4 router.
+	 */
+	if (qmp->pending_orientation != TYPEC_ORIENTATION_NONE) {
+		if (!qmp->usb4_init_count) {
+			qmp->orientation = qmp->pending_orientation;
+
+			if (qmp->init_count)
+				qmp_combo_reconfigure_phy(qmp, qmp->qmpphy_mode);
+		}
+
+		qmp->pending_orientation = TYPEC_ORIENTATION_NONE;
+	}
+
 	mutex_unlock(&qmp->phy_mutex);
 
 	return 0;
@@ -5082,16 +5103,38 @@ static int qmp_combo_typec_switch_set(struct typec_switch_dev *sw,
 {
 	struct qmp_combo *qmp = typec_switch_get_drvdata(sw);
 
+	guard(mutex)(&qmp->phy_mutex);
+
 	if (qmp->qmpphy_mode == QMPPHY_MODE_USB4) {
 		/* QMPPHY has no orientation handling in USB4 mode, don't cache the setting */
 		qmp->orientation = TYPEC_ORIENTATION_NONE;
+		qmp->pending_orientation = TYPEC_ORIENTATION_NONE;
 		return 0;
 	}
 
-	if (orientation == qmp->orientation || orientation == TYPEC_ORIENTATION_NONE)
+	if (orientation == TYPEC_ORIENTATION_NONE)
 		return 0;
 
-	guard(mutex)(&qmp->phy_mutex);
+	if (orientation == qmp->orientation) {
+		/* Flipped back before a deferred change got applied */
+		qmp->pending_orientation = TYPEC_ORIENTATION_NONE;
+		return 0;
+	}
+
+	/*
+	 * Reconfiguring the PHY for the new orientation resets the whole
+	 * QMPPHY, including the DP PLL that clocks a running DP link. Doing
+	 * that under an active DP link leaves the display hardware running
+	 * off a PHY that has been reset, which takes the system down. Defer
+	 * the change until the DP PHY is powered off.
+	 */
+	if (qmp->dp_powered_on) {
+		dev_dbg(qmp->dev, "typec_switch_set: DP PHY is in use, deferring orientation %d\n",
+			orientation);
+		qmp->pending_orientation = orientation;
+		return 0;
+	}
+
 	qmp->orientation = orientation;
 
 	/*
@@ -5172,6 +5215,15 @@ static int qmp_combo_typec_mux_set(struct typec_mux_dev *mux, struct typec_mux_s
 		return 0;
 	}
 
+	/*
+	 * The PHY gets reconfigured right away, so take along an orientation
+	 * change that is still waiting for the DP PHY to be powered off.
+	 */
+	if (qmp->pending_orientation != TYPEC_ORIENTATION_NONE) {
+		qmp->orientation = qmp->pending_orientation;
+		qmp->pending_orientation = TYPEC_ORIENTATION_NONE;
+	}
+
 	/* The mux still receives Type-C events, even if all PHYs are uninitialized */
 	if (!qmp->init_count)
 		return 0;
@@ -5518,6 +5570,7 @@ static int qmp_combo_probe(struct platform_device *pdev)
 	dev_set_drvdata(dev, qmp);
 
 	qmp->orientation = TYPEC_ORIENTATION_NORMAL;
+	qmp->pending_orientation = TYPEC_ORIENTATION_NONE;
 
 	qmp->cfg = of_device_get_match_data(dev);
 	if (!qmp->cfg)

-- 
2.54.0


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy

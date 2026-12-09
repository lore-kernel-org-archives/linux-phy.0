Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAF91606A32D
	for <linux-phy@archiver.kernel.org>; Wed,  9 Dec 2026 10:56:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UR9IgGxS;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B8wU3OBv;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TbXzh962
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:MIME-Version:Subject:
	Date:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=UvHk5FcuoexI+2I5J0c8P/xXfPKb13Eup4+hkBA7oYs=; b=UR9IgGxSN2ZK0uK40GWMmCNFX6
	nhT1C7I1KorP0sl2QYXH76jNrsFL8z5kZTo/5TkvV92LOAwNfX0W9JvcdCPDQxag99ghGFeIeHzrY
	C6PlmN3S1Zcloc3+uecDGK5ACWDi58i6m0eFAeDpP2AXuDVH6dixcIZ01ZfSXcLh9o+wPM12EVaFY
	1ClZZnISq7+tQzAXH+nxF3MI71+XGhQAWOiVit2OOZAbrXQP2nYny5z0lZg3/EhIj0PHpnr2AYAtZ
	94RbKsL3TVnICxf0ZjGCxm4FQRrgtkRbyyPS89qodYNH3mYbNb+JlWtHPAemfSwD/HlAwPMcfvzDK
	Un1ssAPw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFLs-0000000Bhg8-1nBS;
	Wed, 09 Dec 2026 10:56:48 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFLg-0000000BhcG-1PvQ
	for linux-phy@lists.infradead.org;
	Wed, 09 Dec 2026 10:56:41 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASKVe423116
	for <linux-phy@lists.infradead.org>; Wed, 9 Dec 2026 10:56:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=yTucB7a/88IiRzAmJliJAR
	heoUcm7MWkRLbJ/cGpOwc=; b=B8wU3OBv+X3iRw9myy689E83zK6/RnQJnJNse4
	RMlvlcUPz0FHv+W7UjmYm911KnXkei6iYCCyV04VntIWJWuY054yprTzgLjQ4sEO
	Glpgp79nKUiw4Xo+uOLsSX4eYvyTU8cXtKYnHQaCOopYxKCW0UDsbFYIzOra8WJf
	GKIEDSGD8DYNZWIu7x4K9w9vpl1gSU6hz9/dKi7WtJDftj0Oolne+xYeZY4ScVsr
	3Z2VecnxFU7lRkBCwUf0eI1myvKHwK27js14AMHZZfCRwCsES2e+j3Y+ASG00J0k
	9fYkBHFP//WPSOJttRbk9W7IvOdWZWivoRb3QWktbsodPq6g==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqbv3a73-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 09 Dec 2026 10:56:30 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7d2cba05824so616176137.1
        for <linux-phy@lists.infradead.org>; Wed, 09 Dec 2026 02:56:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796813790; x=1797418590; darn=lists.infradead.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yTucB7a/88IiRzAmJliJARheoUcm7MWkRLbJ/cGpOwc=;
        b=TbXzh962AdMeMIor9vF8+s1KkrnHn7grHIIBgFlqvDWZX76/ySoAERLhYXlpugcU72
         w07NGLrFf5vs/DGItY8ji18Gcz4yL8YR80fCO7OkLxGjUYTx++yiYJQWU8/ZfTAwd2IQ
         zfAVw5k/Qzj68HnHsXDgaZDxPsdQLHBrxGLwHXbEX1WqVup/BZMllYXfLIo86bvfL7+h
         XPgzE/+PSpRnnXLwzLj+RAmsBLSMIjhJoHRJeTvljvnOmwCdBJ+OMjnmgfEAUGPQrmAi
         9aj/rV/BLvDspf1VwpBBsKjYeDzXr4QPKypZBQjGUY+LZ770Syf649R68/kGbU8ZOUUU
         4xww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796813790; x=1797418590;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=yTucB7a/88IiRzAmJliJARheoUcm7MWkRLbJ/cGpOwc=;
        b=GLbGXzOq6f2eqmVYq2pPCXg7UyvVQsBBp2JFJJu2kt8fjtxbPv/d89A9DRfntCtIZN
         K+RRsB/JfwQVJIqVUNgA8i1XkMhwfRiFjH7rhtPZit4N094/E+WW1zVCHcTxE1Dnw3RC
         e2aM6pypQ36TAnQkIa7Zq4oAMp9CjpBrjCb38rQqfyVlkX+LMVmPAdC8AVsILZAwfu09
         9R8GIP44HNfRp/4Qp9IMJ1xOzuAoJFzNEoz7JkAJgj6k6BwCCFM5Mf11nSErwRtqhnlk
         LLojQeOoe1UlYghNMfYhj29MPKlyhscAhy4BDD8W52kQwsMVgv0oWP6zca2ZhJhf3ca3
         un2Q==
X-Forwarded-Encrypted: i=1; AL+hErFdIlJE0ppMHat5DuFC2L155Z0RqgVgpgzsRoCyjRF8ARmm5uCTwf1Y+ivZkj0LHMTndLIjqZXvfB0=@lists.infradead.org
X-Gm-Message-State: AB4q+uFul8MWg704ALcldyx/mBHdtLMPfM5EkBggf/O+LmDNk1qx8xkI
	8gegX/cHvTo3tltoWfVHB03yBKaQ4noUhkRVsgcRAUeT1paknripHqwQ+2e+a44tFipg4C+K8nm
	kCxmO/J3BjDomeLWdWs7j7Dcv7ic4Y87VbM+kilPiIrJdaBhnm0ofkhvtNwHXWEDaGARv
X-Gm-Gg: AZFdTZdt2YTwRz857stxRm1tG4lbpNhsjk1GLwRavtunCWvauTCjFAsi9aNEX+U8OW4
	yAFZ4oorKnRWxMpCu3LVao/J3J8rmLH09CJvUVVUzSQku182FBIAye++jS1ZiZU2etKHscatTTP
	mLezhMnd8C7kbNLoQLPKpyjVMGgXG+D6SXtS+7GKi5pEYBwHjS2oCcdlaJGRxfFifGD7P/Rke9B
	umJ4Y/27QYG1vZlF8qU4AxV921oJA1SXZI3jXApD6y9DABixhp2lo46izucArcMmdOnqxX7Bv3+
	9F1Ew92uvf6JzcOWEws5CRQ+i/PLpLTw2Tnuo/4mpVLHpC4jqX3i4SgJ4Yw88QM7CoGJ4dUFZD7
	76cQKPsmTIQ0H12Xsiq0AcNEC2L61NpUnz/AER2ZMB4F5sxfuyRrJVnY=
X-Received: by 2002:a05:6102:a248:b0:7a6:85d6:84c3 with SMTP id ada2fe7eead31-7db48ad0356mr709784137.3.1796813789397;
        Wed, 09 Dec 2026 02:56:29 -0800 (PST)
X-Received: by 2002:a05:6102:a248:b0:7a6:85d6:84c3 with SMTP id ada2fe7eead31-7db48ad0356mr709781137.3.1796813788775;
        Wed, 09 Dec 2026 02:56:28 -0800 (PST)
Received: from [127.0.1.1] ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02885a604sm5661829f8f.24.2026.12.09.02.56.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:56:28 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 12:56:22 +0200
Subject: [PATCH] phy: qcom: qmp-combo: Don't disable the pipe clock on USB
 power on failure
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261209-phy-qcom-qmp-combo-pipe-clk-imbalance-v1-1-781dd2c7a772@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIANUzGWsC/x2NQQqDMBAAvyJ7diFJoWi/UjwkcVOXmmRNQBTx7
 w09DXOZuaBSYarw6i4otHPlnJrovgO/2PQh5Lk5GGWe2qgRZTlx8zniFgUbXUZhIfTrFzk6u9r
 kCe1sBheCGkb9gNaSQoGP/+c93fcPboNR9ncAAAA=
X-Change-ID: 20261209-phy-qcom-qmp-combo-pipe-clk-imbalance-ad28bff08913
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Val Packett <val@packett.cool>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.17-dev-bfad8
X-Developer-Signature: v=1; a=openpgp-sha256; l=1977;
 i=abel.vesa@oss.qualcomm.com; h=from:subject:message-id;
 bh=gFLLLEDvfE29zaqaidlhiqiI52X98+C3fE52tDpt4LQ=;
 b=owEBbQKS/ZANAwAKARtfRMkAlRVWAcsmYgBrGTPZhCjA3iJ/NBIp4w7DfpnlPLbeW5S00yUkQ
 nRflN4uOZSJAjMEAAEKAB0WIQRO8+4RTnqPKsqn0bgbX0TJAJUVVgUCaxkz2QAKCRAbX0TJAJUV
 Vq6FD/9wlONLVLioKw7eLn4LRUIAn+3VraipN3jzyEIDhtbCULeWu9ckI1X9sTqRv7i1TCHYh2k
 bskhwywOvNgQRnjdN3S0MDJf9Zjt9azC+E91uyQALvHP8bGaIHNTQRzPlqMP7FgvcjghacR5ZfY
 Gnt8s3kh9EC6Z35e8TGxvNTPhmLWxw5R+3fxn2u+6KYBjbhiAsHWeLdAyurNUTlT+gnWYApLs4x
 p3pPn1oEtDu4hzY4CtE/wXB/5pMkacTOXvH+FH2RFlU0/6HKPxKRKu6Gp0oc6U9tFKjyje+4p2u
 ZB5zqRvPVpiBVIQA2FIIU7Xk38i22m8vl2VqSZ+HjHcoah6x7A90J8sjAepMWYrVYnEPTlKz/8I
 25vFLS+cWyePgDyTcKBqQvGRK2GWIlH3HAlero8s2vMMejoBKcsowXTacpF8fl+L9VkJ4v0mX1D
 iH7sCO9v2qh1lQ3tjlnzqDXJdigXDH037kRgrLkTwz9MI3Z0L2QEKjoY26bDHi0tMICh7Kfi8If
 L1vCIcMaIw1HiqdVs8A/xLiAP9p6DjIFwxhEQOm/tF0zQM/maITRTBCsuGIGKaAFspSFc7G+kEj
 xxpxjlAuAahF6A1ZRcBgUUjKDdN/3LszyXUStNnDrKZ4Vd7nxQeZiCLwAwb/qAvNBZDSqPtKN+N
 0pGmBqDt4dNiNBQ==
X-Developer-Key: i=abel.vesa@oss.qualcomm.com; a=openpgp;
 fpr=6AFF162D57F4223A8770EF5AF7BF214136F41FAE
X-Proofpoint-GUID: zlqIF8JZM9zuYR7F5aWm4UgY-0Lclp7g
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0MCBTYWx0ZWRfX3ob0H4FrzItc
 qVTBqv3FTDN7sMLJNPycD/S61KKbKJTVdX2AoBvVdorFVRqpeuw0ZXOM5bdQimUqAWwwaN1W7yl
 fJmljkwbWgsm3g+um6HzdJbhPihKSUFLZAqtu+hmQAaEg4Wx+LxUKWODHnwLeYF5Q5+oaSEJK6n
 gyV6mv/qzI38oHpsHZKejN0mSW7AbBy2EWBJGxlNE/MSQWu9e0lKponpdGv1y7u3nDiJu2cDQv+
 UQcwIMifMHkvFSGZy40/p3xORuNjPoDOAhVyMc9J0wcEmaKW1wL/PylPV662bVTK6eJrWOL3jbn
 aPQKLAwJkGhIlyXCH9AZtYgQzSKBb8bIqad7O9u1HKtxHDtW9DEEJe0YXezexM1RBLY5Gp55j68
 /1KSDoKr8tFKoXTyNaEkgf+LwLMapa39q58if+nvgVql4PNJshRrw33O+JmeWC8dJjUdXjOTnF2
 5Qcx6H/ZqP+WzNLDQDA==
X-Authority-Analysis: v=2.4 cv=G/CJgNk5 c=1 sm=1 tr=0 ts=6b1933de cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=vi9RcSMTKAA1w_huo0UA:9 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-ORIG-GUID: zlqIF8JZM9zuYR7F5aWm4UgY-0Lclp7g
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0MCBTYWx0ZWRfX2Y/LlZvfB06b
 a9b5plRTOkx5+X95LnJcMgr6bY2TqiFSPxTmO318HEMqaal3Pd/lyJNBg1xFEiUFdwiNo/6pNBe
 mslBvLTK9ClhZCbo70GC37O8ry3g/xw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 lowpriorityscore=0 bulkscore=0 phishscore=0 suspectscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090040
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_025639_697290_A4C33C2D 
X-CRM114-Status: GOOD (  13.37  )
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
X-Spam-Status: No, score=-22.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since the pipe clock got moved to qmp_combo_com_init() and
qmp_combo_com_exit(), qmp_combo_usb_power_on() no longer enables it, but
its error path still disables it.

So when the PCS does not come up, the pipe clock gets disabled there and
then once more by the following qmp_combo_com_exit(), either from the
caller's error path in qmp_combo_usb_init() or qmp_combo_usb4_init(), or
from the next forced qmp_combo_com_exit() on a mode or orientation
switch, which triggers:

  gcc_usb3_sec_phy_pipe_clk already disabled
  WARNING: drivers/clk/clk.c:1259 at clk_core_disable+0xa0/0xb0
  ...
  gcc_usb3_sec_phy_pipe_clk already unprepared
  WARNING: drivers/clk/clk.c:1118 at clk_core_unprepare+0xe4/0x110

Leave the pipe clock to qmp_combo_com_exit().

Fixes: f546912bcac6 ("phy: qcom: qmp-combo: Move pipe_clk on/off to common")
Cc: stable@vger.kernel.org
Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
Prepared with help from an LLM-based assistant.
---
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index 3acf28c7d7b2..bccf60846ff8 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -4410,15 +4410,10 @@ static int qmp_combo_usb_power_on(struct phy *phy)
 			PHY_INIT_COMPLETE_TIMEOUT);
 	if (ret) {
 		dev_err(qmp->dev, "phy initialization timed-out\n");
-		goto err_disable_pipe_clk;
+		return ret;
 	}
 
 	return 0;
-
-err_disable_pipe_clk:
-	clk_disable_unprepare(qmp->pipe_clk);
-
-	return ret;
 }
 
 static int qmp_combo_usb_power_off(struct phy *phy)

---
base-commit: 495f98f8dc61da7c5d9ad11ac7d07ee2cd2154cc
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/phy/linux-phy.git next
change-id: 20261209-phy-qcom-qmp-combo-pipe-clk-imbalance-ad28bff08913

Best regards,
--  

Abel


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy

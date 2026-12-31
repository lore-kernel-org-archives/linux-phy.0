Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60FE9606A31F
	for <linux-phy@archiver.kernel.org>; Thu, 31 Dec 2026 15:20:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=H7SDB0Qb;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DuXPipiR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZhimgdmH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=daBLr6avK//09Mgd961mfKB9aSWbUUNq+OMqrGfOr20=; b=H7SDB0Qb/IeiV7/alUPqKhcmEX
	7W6O815mK2YuJ70OyLv1gUeqVX2nvZSBsrTuFejhSDW9kB+ZiB0zQzquSlL6va06CjoV35CnINiWA
	Z59Elv6G8JVq5NxcCvaKpVpAZvUKa6f08ykr47TLRuIBBUml1PfNIsKXIUcnv16xW5zCVmwjSckjK
	vgpClmnQhtHKc3ch5mBTANpX8Bvv9OlIWQCQuvaagDzMYY0G7/a1Es2TBeCklIG7388zJ0Eq5Ugnl
	Kaxf4L9mAAV4Uot9Zq2Z3kIdN1V8Ek9C0xyUP0Rqnlb66ksIcL9Q+N61Q3RDpp8Yr8+YkeiMajLaD
	/JkwfCnA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjHxM-00000000FOi-0aqw;
	Thu, 31 Dec 2026 15:20:44 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjHxJ-00000000FNT-2zkU
	for linux-phy@lists.infradead.org;
	Thu, 31 Dec 2026 15:20:42 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVCfilN688906
	for <linux-phy@lists.infradead.org>; Thu, 31 Dec 2026 15:20:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SDEQQQfmAsl0rGxOY66XNrJVlIcaopMDu7yscuhXUms=; b=DuXPipiR5YK1sV4M
	FUfdA9EvH8bcTfu8X6I5WaMJjc7UIY5DuEhhBQMTiE4uOfo94Tg7POo9f+mvsw0P
	8SOxD+wU5djwmOO8N9fOnOUodoxi6qUUpAz0PH6MV6XfIcymiTRjdBVDRclbjaS0
	XckKp6b3SVJaYANj2S1gUHCFJEG+jETiii3aCwnP1Ypl5smgb1MiaRTjdV4mtt0g
	y/lHwH7o4KxavvjSCaR3kuF/sLg2dKtYYwkjV6lbfFHZp/F2O4GbkeAEuavlJCpS
	0HBa/ImK8hm+WQfC5lDuctPWV46TnXISSqLIAt8yrTzV2ZU37WzNrbAuDfgdMSkf
	Dkqq/w==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwp3y0h4w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Thu, 31 Dec 2026 15:20:41 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9538d0fc59aso1604653185a.1
        for <linux-phy@lists.infradead.org>; Thu, 31 Dec 2026 07:20:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798730440; x=1799335240; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SDEQQQfmAsl0rGxOY66XNrJVlIcaopMDu7yscuhXUms=;
        b=ZhimgdmHiUycZJ297n+4b5Vha6p+u2AlHOP1g4EBy1302HzUj60V9T9GT30TSzJ2Qi
         t/5siXL90wcV9ZjE9oWUBC9rsbPsnNs1jgbrA0mMi87tlW0EXF9LePkKDuKnjR3eQpWC
         kQPt1SaMncKh0xS5pV6rqdwJgSd1nZS3k8rjX4OStAbXZKCUzSeeeb4HUtU369UxNoYF
         Ee+UsTOkHSwdD0MOe+kz1uzuXJ2D6PKAOhIBKSa6oP1e+u12TBsJ9t3tbftnsXnF76Tp
         AYvQL3EFtxfOwi/qy9LuSdbvKlhCuMNY+Jle5C14SzSr4FQ2NqqT8pWqLrdiUy+4ok4o
         vAuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798730440; x=1799335240;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SDEQQQfmAsl0rGxOY66XNrJVlIcaopMDu7yscuhXUms=;
        b=IfKScgz/RLRuoLkkTXCVJey7DtQWG+Lj0BlSaxrCj+gYw2M8Efw99++uZLLpbMbRM1
         sUj3lKbu2r/9xFUz0xIbT5b/dKf/D2HCtVaK0ikaJHwCgRW+c5mbwmjsmymYSyuOrXfe
         rbpY+cfZzIvuhdwS7gjwc7mD/LG53wLMF1JQ8cfgxNJiwEP82Cs4HWZx/Z6doGxvIDnV
         5RI103V639neGpQUvWIVIUNFghZ4Xik5+hi0DXEAkesDaRVvaBA75F0ud/+x/YJyfOCc
         xN8+PA4vh/m1QHxGg5wTA8xxh8MjAm2+z4aRZAmLZZqvP0pDe0bfhPGZtmmumx6TSpEg
         pVrg==
X-Forwarded-Encrypted: i=1; AL+hErHClCAJ9p4KqJJ218jzWRjFlzoL/yVgRtyW5FEAOyDfFBRqh1hCb3F0LLsctnjrOWKb56GR+voLvMU=@lists.infradead.org
X-Gm-Message-State: AB4q+uEtC7zebhObgz1vCQM0cY0kh4JqnIcpy/dl9soyUT6TLVSx5IFg
	41bWwnPVILd6H9dHlohrTb9YiqsGpBFIr8+4w6padsnm41uSXAr6ecwVBskn4kAvNYMI+scm//9
	BNcSFgqxXgFdbAOhl9uTH6pbONBULiPb13v1T236vDWx8X6YzbrqAux0aChsU3wgg9bnE9QXHt7
	gjRn0=
X-Gm-Gg: AZFdTZdOErw+QEWEfqw9WLIGUXVfAgHaGNBq9suquJsFJpVZOgsuN8PFRiefzUClzJq
	CPqfL+iyNxgLKOf2vem/YxA3+QVe0z3Cuchh8QCgIIPw27PyN1YeaUq3HbJUTFECRh2E6ZZbIOM
	hSBYiOvl1UxmPz4imUoAW8/D2InVJ9aVbiXwEXdeDIxdQp9q/xoM67hqsCGKF/++VYGuB0h/7Fl
	eoJFMsoIWa7/1PHQWxVTPQBRBFsvD9QURJ9Dghe3pXDdaLXfi7K6n12btWsnJAGBhqHzzldE87D
	Dij9QZ0lvBHOaRMfa5DHuO7O/BNLBxfIWNxbgT+5xx2CiGJjcT4+jhY0HuYUaNFt/y+WisOCAuv
	dvpfZJV5vc9GwsyAi7cBUteqj+djc74Uo4GLZvdWfqbm+satpb6yYoZlmMocwk3Gd9s3SQRUo8f
	QVbKBP0XB7dDghmZtimf0lbcLBThlsJmmJjdRqrpbJ1GhO61Uea/StVoUky9tyl3fBUHk8gsvv
X-Received: by 2002:a05:620a:2981:b0:953:de73:4557 with SMTP id af79cd13be357-9562b2684c1mr5369670785a.18.1798730439918;
        Thu, 31 Dec 2026 07:20:39 -0800 (PST)
X-Received: by 2002:a05:620a:2981:b0:953:de73:4557 with SMTP id af79cd13be357-9562b2684c1mr5369662685a.18.1798730439183;
        Thu, 31 Dec 2026 07:20:39 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3cb86e62c4fsm22841631fa.36.2026.12.31.07.20.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 07:20:37 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 17:20:16 +0200
Subject: [PATCH v3 3/7] phy: qcom-usb-hsic: do not run the sleep
 calibration clock
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261231-msm8974-usb-hsic-v3-3-d48dbdedb45d@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3173;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=/2SsIxhL+lKsb2y+Za8FdGjZkX8W0UDdgCVMzBvBKwE=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrNnK6ygJLVE+eOnODtoSMmuto+Ao5rnRdP58Eh
 giFZf0ga+iJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazZyugAKCRCLPIo+Aiko
 1XDBB/4tXMJ/h15f/qdbB7M3Qi1swCwIihUYJuinWkAVqFu+mbH+8aeIxWoMTPRZF2td9fiM5HD
 6W9yw9KFGYb2zvtJvpYAp2ZN2CSWxizUmefmGOOBMegK9herPe5r+jDtQ1PPC5cGCPsocJbA8Bv
 TioWxnW25Sg+CxmzIM/aPQqStUU+2ihZiYf8RiGR3XVHMI7RPx2MxGLk/xUpZtL0XQ5dQ8hWCjL
 jgCv0QRsOIJCPx+sTiUP8TYe31E+piQkpCkm0jyADJ91HjAncoS5Crv9g87NVJXlK1dxdlHqJFg
 9EgB0pEYvIVwKK7HkZYHCofC11lZKERiIg2lETow06Nq36Pn
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: Roa8UUU1LOcXOxoTVpbm88EKieVQgf5x
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA2MSBTYWx0ZWRfX52AVcgXKTy0H
 7pj+GSTY4+3V5g/h2eJDZhp+4hJkKGVNhJ3kXhCKEzI2AJMZ6vJWe3vNdfxTi3KZ4nIEfdaxGE7
 enkUxLjwvcwjaofrXkA6KaW28oOHf8k=
X-Proofpoint-ORIG-GUID: Roa8UUU1LOcXOxoTVpbm88EKieVQgf5x
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA2MSBTYWx0ZWRfX6+e88rRxwX2O
 h+1HRelyTkN3GOgj5CieXbkzeVpgQ7FAZhS9CSk9d41fxUZxLnm7RQSndoGiiGNCshZ739gsWTM
 cP5v/QAE+NQSHPZS5vFb+nUkpuxoIizkgDso6Q5ECsfCL7PryksVssDc5NrbFDIEKhH0GIZ0idU
 Fd6h/+r8u5cyDI+jQUjnx2ysNLvPSwkABkzJpZ90WgKOVC2b0Lp5HfPZG9qI94k32st5Isg4cxA
 Ov5oX8jlEmFc44yySmh6slFHNn+Xiq3rGdxMi4gowvCcegaJ8zejJodeFy0ZE6bGdeBerBa4UJ3
 Scba1anqqd03HUEJ5mKTjSufGvITFd31IVHyZJef1O0SGZsv5g7YS9MpDxdL1+H1Tgkor7rWQfL
 3WJJxkGQJ4Wx9qBbzaQKX9UpBY19A0OAw6M7OfQ/Z7IFGQiHvnknP0oGEuX8mLqldoRPdW15g/x
 OS5RrY1r6Y82U2UeJxg==
X-Authority-Analysis: v=2.4 cv=IZISymqa c=1 sm=1 tr=0 ts=6b3672c9 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=sLAUd6rJZ43N6hTgV8wA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_04,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 clxscore=1015 spamscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310061
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_072041_765547_6E8373B8 
X-CRM114-Status: GOOD (  15.72  )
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

With the cal_sleep (32 kHz IO calibration sleep) clock running, the
HSIC PHY engages its sleep calibration: the strobe/data pad
calibration converges to different values than with the active
calibration alone, HSIC_CFG reports the sleep calibration state, and
the port no longer detects a device connect - an onboard HSIC hub
signalling its attach after reset is never seen (observed on the
APQ8074 Dragonboard against its USB4604 hub, by comparing the ULPI
register state against the vendor kernel, which never enables this
clock: with cal_sleep enabled ULPI HSIC_CFG reads 0xab and the pad
registers 0x0f/0x0d, without it 0xa9 and 0x10/0x10, matching the
working vendor configuration).

Stop requesting and enabling the cal_sleep clock.

Fixes: 605b8652f7f0 ("phy: Add support for Qualcomm's USB HSIC phy")
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-usb-hsic.c | 18 +++++++-----------
 1 file changed, 7 insertions(+), 11 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-usb-hsic.c b/drivers/phy/qualcomm/phy-qcom-usb-hsic.c
index 492559c5aa01..46f3a64f728b 100644
--- a/drivers/phy/qualcomm/phy-qcom-usb-hsic.c
+++ b/drivers/phy/qualcomm/phy-qcom-usb-hsic.c
@@ -20,7 +20,6 @@ struct qcom_usb_hsic_phy {
 	struct pinctrl *pctl;
 	struct clk *phy_clk;
 	struct clk *cal_clk;
-	struct clk *cal_sleep_clk;
 };
 
 static int qcom_usb_hsic_phy_power_on(struct phy *phy)
@@ -38,9 +37,13 @@ static int qcom_usb_hsic_phy_power_on(struct phy *phy)
 	if (ret)
 		goto err_cal;
 
-	ret = clk_prepare_enable(uphy->cal_sleep_clk);
-	if (ret)
-		goto err_sleep;
+	/*
+	 * The sleep calibration clock must not run: with it enabled the PHY
+	 * engages sleep calibration (the strobe/data pad calibration
+	 * converges to different values and HSIC_CFG reports the sleep
+	 * calibration state), and the port does not detect a device connect.
+	 * The vendor driver never enables this clock.
+	 */
 
 	/* Set periodic calibration interval to ~2.048sec in HSIC_IO_CAL_REG */
 	ret = ulpi_write(ulpi, ULPI_HSIC_IO_CAL, 0xff);
@@ -76,8 +79,6 @@ static int qcom_usb_hsic_phy_power_on(struct phy *phy)
 
 	return ret;
 err_ulpi:
-	clk_disable_unprepare(uphy->cal_sleep_clk);
-err_sleep:
 	clk_disable_unprepare(uphy->cal_clk);
 err_cal:
 	clk_disable_unprepare(uphy->phy_clk);
@@ -88,7 +89,6 @@ static int qcom_usb_hsic_phy_power_off(struct phy *phy)
 {
 	struct qcom_usb_hsic_phy *uphy = phy_get_drvdata(phy);
 
-	clk_disable_unprepare(uphy->cal_sleep_clk);
 	clk_disable_unprepare(uphy->cal_clk);
 	clk_disable_unprepare(uphy->phy_clk);
 
@@ -125,10 +125,6 @@ static int qcom_usb_hsic_phy_probe(struct ulpi *ulpi)
 	if (IS_ERR(clk))
 		return PTR_ERR(clk);
 
-	uphy->cal_sleep_clk = clk = devm_clk_get(&ulpi->dev, "cal_sleep");
-	if (IS_ERR(clk))
-		return PTR_ERR(clk);
-
 	uphy->phy = devm_phy_create(&ulpi->dev, ulpi->dev.of_node,
 				    &qcom_usb_hsic_phy_ops);
 	if (IS_ERR(uphy->phy))

-- 
2.47.3


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy

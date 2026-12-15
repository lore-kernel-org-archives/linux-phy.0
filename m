Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35631606A31F
	for <linux-phy@archiver.kernel.org>; Tue, 15 Dec 2026 17:15:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=K0YiwZCc;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eIws0ogY;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KZ/Ag9aJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=x20XVRC6loxs9KcQ9jLBRK32AC9vXCdMqLCoy7xqsLQ=; b=K0YiwZCcx0EsKX6KRQ25Nkdfj6
	LbRckmvfFiHgbXUqM1BlnWa2Ai6XEOvueU7mDYCCA2J7yjE5Aa2ce3FMR4+wdJu6xULfX91bv4qDI
	OF3DIdPRKL3WOoepShmW4BlCINFTeyHNhxuyya1Lf+aE1bmKn9zcETY2Ic0JD8kXeEhjPZJmU9E07
	s0Mo2O3at8qdI34sJlk2Ap8CPAHYk3HHAOFGeER6XDAfKK4uJHMI4t8jche6+cy9fgCcj1U+zIwFO
	yXh7k9lCRMNQWsSQjt0BBrANO5u9ARRE/JE3aEHqXM9grmiWkPkyilpOkDf3EVJ0iKhJ3G9BjoFL4
	OlzEre2A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdW7D-0000000BFTG-34vj;
	Tue, 15 Dec 2026 17:15:03 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdW79-0000000BFQu-2Vlr
	for linux-phy@lists.infradead.org;
	Tue, 15 Dec 2026 17:15:00 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwK5l1406962
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 17:14:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	v9DbLmmWym20ebRe9lFp2hdSk0vETvl5EqI99O8DzNM=; b=eIws0ogYb+EOs5ds
	W9L1BZBOsc5PiZmmEo0K7ykLSHj49eUXBqkoks9cUnUkC83759ROdDaDBX7WVqDG
	r+u8f5oYgWd2DrrQKX+z1ZVghFqqKLs/Vg0Wks/FRSOgvk6e1tGQke1TX3kmQAGQ
	VtNs5MZ/NVLjkimzkygb4AHskBWNTccG/RQktjIxunj08pwe9MNSrtc/yNez/gkS
	LjHL9hQ10Ll5NLJh/NbT6kUqttvGgtnZgMSjDKOhHN66kEBT9PwHGpEDxK1vmnYF
	Tr0MJ68nHCrd4ch/z+ZOKN+mFmjrIAC66h7xD31uwkoQu497WZCejD+jjPOcVJn3
	HMElZg==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh0b1qn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 17:14:58 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7d2c415bb8fso83749137.0
        for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 09:14:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797354898; x=1797959698; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v9DbLmmWym20ebRe9lFp2hdSk0vETvl5EqI99O8DzNM=;
        b=KZ/Ag9aJXBNCYMIjgGly1a1xEUFfG0PWihL36LPv9GmfCd3E+pwIar8D/+CpWD+9tG
         mEXHixYxQg0y7evNz3JfRW1PxXq/FTTnM1B+gM162OiNtd1M3IqYEmgFkypuMQCHgOp5
         S+APYOc14gpJKCp6y50jYVTSiVzLNDNU24ajhKyGkEajGYQW9cJw/bGvP9juMKN7GM/K
         jw5V6OCBMdTW7WXA75tgWdawsJ3svoKEhy4kquj59zJIeqezPl8/GbQQ2x69K0jQ8IuZ
         t2k3sKrl1QM84zL0kHoRQXtBYxepQtzWtWl9rEZCAvVtnAJgn3g2CJ6UFVRTmcHANArT
         FGXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354898; x=1797959698;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v9DbLmmWym20ebRe9lFp2hdSk0vETvl5EqI99O8DzNM=;
        b=oe6lCEmiQLZHSaEXBlO+5wajM1znFlsmpv7lQCwXAWdDW3jZV6EROZ82qbquIlj4TJ
         uAuLhYC4mzn8vQNLxSZuEmBcvFSpakqaLvck3YZcg1IoftkTDp+wwRoSorFGhPFsqcx6
         5QZ7Nvnr904192VYAxpMlfGHjEhqbHIduFinj79w6aiDOBXGVxdnl9Nlp8/oHtBrOAWW
         U03VCXnLdVbq1mNK8UD5kpM3RTYc0HoWgtjNYZ8Srbvk982e+UwSYtWUhmYeSQGERhQL
         v9bGcw3g/UAZgFaJQkGCBHeXCU9fkV+eZRudEcMPCHqAMjHlSHQ62xQIYuDY8xE4L6HU
         sonA==
X-Forwarded-Encrypted: i=1; AL+hErHHF7S9syS3hSc4L6Qi8dtcK4gf/MMX9fhaYQMeCu19yqjYIyeZh8H6u/FWzBC7U1o4d3Xli35MyiY=@lists.infradead.org
X-Gm-Message-State: AB4q+uHpnpK96SJWt2DbHuqcDVP9UZaH6K6rT1ThkxGfWHxgGm3WJef0
	h6UXQ0iJUsGX0XnP8HPRZu/e6icg+e6T6KcZsIm5QCDj1w0l9LR/cC0ig2h3cqtNZ6qHIsLCHFu
	ZwpdmEbJYhtSUqJ9BMZQaIatOrnmlGkjyN6kvXSMaPu9BTEeDqPHAIXwzANnZ8FFFp1zQ
X-Gm-Gg: AZFdTZdIYYi5koU5tor6FAxaJPWPi16cWehMffC7Nd48gZu0z9aSy79Cl6cGajbNRic
	WX7vz5ePTie7lC0QqJRm214aIgKCpCRd8sOuEtTtUShqTk5P+hmCpNO1W0ovSZK3bzbgaLqEz7Z
	w3JTQpv/4/B9yjMh8LhxSwzPgYJX74B45HjYN4hYzighGID/peRX9vCz3iD9l96xb66bZKwaFcD
	+NbgU1srCKNEc7TuN/I4DarOq1HdSB+KdOFVQ9dkfCCy4yue7dQ4I4IAtEV+6uHhDWqsbGCTqNs
	uZK30sx7NFpQ1H2u7bwD+DWdSRGwLZAc/20ObTI2o+NuZ3lUIY7iEhPnAq31QgszAiMtj+r8qHF
	yoXgT8FBH1Cs7CLwSdomAKqVe82fvpNLicjInioXtuB63KTrl1Dr8nWyWfmr6xRq7muyfyoc9P4
	Vn2PH8Nz3EUnolFjWsFvm+XnIY/szxBWqYOruEOyLP3StcqY2z0SVmbYQreMCmkcUNN+aXwU5l
X-Received: by 2002:a05:6102:5123:b0:7d6:864a:5523 with SMTP id ada2fe7eead31-7dbd046341fmr5140137.27.1797354897900;
        Tue, 15 Dec 2026 09:14:57 -0800 (PST)
X-Received: by 2002:a05:6102:5123:b0:7d6:864a:5523 with SMTP id ada2fe7eead31-7dbd046341fmr5121137.27.1797354897416;
        Tue, 15 Dec 2026 09:14:57 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c540272446sm599808e87.10.2026.12.15.09.14.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:14:56 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:14:41 +0200
Subject: [PATCH v2 03/14] phy: qcom-ipq806x-usb: fix the SS PHY
 TEST_POWERDOWN bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261215-msm8974-usb3-v2-3-355309fd8af2@oss.qualcomm.com>
References: <20261215-msm8974-usb3-v2-0-355309fd8af2@oss.qualcomm.com>
In-Reply-To: <20261215-msm8974-usb3-v2-0-355309fd8af2@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1309;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=dtQT7W6sXZEnLa011dBIa0Hd6meN2+dKj78WXfvw5GU=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIXWDfZ15F3NCACNyBJGBBI+klcC9YNaDeuWrX
 QLN8YAmMUWJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayF1gwAKCRCLPIo+Aiko
 1fntCACXxaeylkCJGsBrO0UurMvyvEedSeZCEMFKW2rDN+ddCvl0XWpMORrDjONNotj1K1aLQ2o
 sxZnd4lFelMxg9Xgv/0GpnRQNLeUkj8c79oR3SDH+WxIe3uxH1GO8PQF8f4sq8fWrV63CDLKgLU
 2zOAxtoXx6seMslEQCWidLi0vJkC9b17rJgunzFBAwO6FJTtEtqw97PVV/PbbHo6WzIpRcqQt32
 AdNwoo8zMzYXLR3QZJ4Cgwc3VMVJSYdPun7IK6jBIBC642WO2ykBvKFMpQKeStBJZo883AEHKqk
 wA/h68FAuXwZKk0eKUjS/dM2IRuRY1gU5vmckoP/yfXbUbr0
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfX38gZm+XmGUXj
 jG30zzEcrJQekg+A4vVili9fLSzToXP9bT3kDxEqtF4GTJ7pAsBEHPfRaaAzytRdSFI9SG3Wxxz
 wqEfH2IN4J9pu/5OPWsIs/fXkGnN7h/Gh0OUl0nvDi4gF7vJNeD74JtVB8b53urOZjQptHnMQfw
 FonDIKJcUoSD21QTdf/AhXzAMozOv+4muW1tf0tiDpL31ULAVCzWkFZv1yJ4nt385EiB2A64l53
 Qpehchr6T09b+RENWWqRBKCggNlOl4lg1W1W7ek3dR/lwYSvowdQLhmfO6fERe/UrkvR14pIc9M
 2em4p6mhPoUtsEYJJ7w/Nwps9PwfjJOGnlW75Q0FlAHov7ekbMQzNkKligbQ7QotH92wE/gvNtP
 J/inrv/ztLLqCoNTPNcEFr2bJSQL1hnqri2CA7rZZtAlaGb6RCunmzACS2gr+jtTJVDWD1XlMl4
 5JgBA6X6Slbqxhe484A==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b217593 cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=dvWP00IZLZjrm0WsKW4A:9 a=QEXdDO2ut3YA:10 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfXyedljbU3dSWf
 iDjvpfwLr3IP45RR4KlGoueWLkFhesMR5dYSsfht3xjnsnT2hwfiY1yXJXeMS508MxKtOOANhH8
 U4J17wNJ/1LXTVYACTqZgyQA+0pyXMc=
X-Proofpoint-ORIG-GUID: DnfKhbGnqItKtjqJ4oVHcfappNuyBL_G
X-Proofpoint-GUID: DnfKhbGnqItKtjqJ4oVHcfappNuyBL_G
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150068
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_091459_667517_4019E394 
X-CRM114-Status: GOOD (  14.25  )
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The SS PHY exit sequence tries to put the PHY into retention via the
TEST_POWERDOWN bit of SS_PHY_CTRL, but defines that bit as BIT(27). In
the DWC3 QSCRATCH SS_PHY_CTRL register TEST_POWERDOWN is bit 26 (see
the downstream phy-msm-ssusb driver for the same IP generation), so the
sequence pokes an unrelated bit and the PHY is never powered down.

Fixes: ef19b117b834 ("phy: qualcomm: add qcom ipq806x dwc usb phy driver")
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
index c7e726d00edc..c41c53828f51 100644
--- a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
+++ b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
@@ -46,7 +46,7 @@
 
 /* PHY_CTRL_REG */
 #define SSUSB_CTRL_REF_USE_PAD		BIT(28)
-#define SSUSB_CTRL_TEST_POWERDOWN	BIT(27)
+#define SSUSB_CTRL_TEST_POWERDOWN	BIT(26)
 #define SSUSB_CTRL_LANE0_PWR_PRESENT	BIT(24)
 #define SSUSB_CTRL_SS_PHY_EN		BIT(8)
 #define SSUSB_CTRL_SS_PHY_RESET		BIT(7)

-- 
2.47.3


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy

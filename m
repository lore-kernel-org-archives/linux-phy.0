Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87834606A331
	for <linux-phy@archiver.kernel.org>; Tue, 15 Dec 2026 17:15:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rTQRfHjM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=E8P2eMW5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WuA825ti
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0pc9E0Zsu/P/ftIMh6yPKjO+Q3TWk9bGNtKjNn2Hbbw=; b=rTQRfHjMk4xTAaO4yzuS5+wKSK
	CP/Tt7dmC+BE1ej/hTfUVht4azJllay5Kc+pK/SIyQJo1/kgNlfO/T92BBlg2MPduEQF9rhQA7z+k
	oCwjs74EXs8tE/kx9FBDSrTfJGM5itFzUc7ENTz+yVgWNVI77engrmJpGnClvAOsGsJR08h7vLE7C
	swIRxCzg9KWrxaA94+OavafaK8n1ugZQMWlgPGJyMtp1gfXmnTsJ+2rUKKkx+g7rz+qE798Hg59hT
	EWvcOKlGuBy5wvC2A8NeiV0rmAzVaWIpCs9/2w1C7iwPMBazIBv83juSOc8jouwt2T2wnEjvj7Zrr
	zl3HSLkw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdW7Q-0000000BFXx-0lo7;
	Tue, 15 Dec 2026 17:15:16 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdW7H-0000000BFUZ-1Vp8
	for linux-phy@lists.infradead.org;
	Tue, 15 Dec 2026 17:15:12 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwQHm889834
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 17:15:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SVQSylO4eJjdBE2LsWPdKC0PK7z3KWgbreKOrvlCXsw=; b=E8P2eMW5UXNxxwoe
	JDL093mR6H3/x6my7jhtiezW/P4jgA6MIStC8pu5RFn94kwFCuaDF6w86SvHvOdW
	Q7sKxf7dGGnAT0f7kKzFGLhTGn7gTs9hnxAHJfVX5IicMJ2eu443z1JMPiQPgfCS
	5H4K5CDsNthuwNLHa436R9iLPpCaqJ3B7FdDv/jNaMaGBqJYfgSekaawnFKrahJQ
	PHO5FtFP4Wbnk8fDv/mFbgu1FGxg1v1RA07AAI3a1vt24/S6qXTDSO+NKtSzNmL/
	UnlNadSti9HEp3OuVL9lg58SQD2sgWijebT1LOkGnd2OUe+qoBydBJGvy/7QVVnW
	yzvMaw==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk8m48b0c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 17:15:06 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7db11133c3aso753817137.3
        for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 09:15:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797354906; x=1797959706; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SVQSylO4eJjdBE2LsWPdKC0PK7z3KWgbreKOrvlCXsw=;
        b=WuA825ti6KH1skWkMRf5wRT1S3GopvCRoXvAlshuavf0J38DKG8refkVsmbHdkrUTW
         hL5EEDFO5m1sYRyIChAl8KNCry+cehZTy3ut2SxobxFZU7C8MNa2N5UYx3JBHdXv+gDY
         iUgfr65rmIirVB+kfqh91LZ+KChHPdiBHcNAOQsHaHmq9XOYo8UjFK+oj7BGHF4VXSj1
         dEG5wPXBW+P82LtWUlFNUelPSG3Ycfahi1LqZW6r27Lz5t8yo4QWza4aIOLllbZ8+o+w
         ZbOhsvAIsxjgzXEh1h3v2xprw5LKg/T8U1RM8Rc0nQnt8cOK41Gw8aOWZUldiHbWHXEI
         /4IA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354906; x=1797959706;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SVQSylO4eJjdBE2LsWPdKC0PK7z3KWgbreKOrvlCXsw=;
        b=v7oPlqeZngr8G3FF6QA3dwdb4QtFHsy3CK2aA3fC9AsmN1uxvJQklE9lrVlpj/vf0z
         lZdyS7i2zAGYr7MFqH29MpJZiILpV8tewbJy9uWPE4IDDQe+sTnow2VsEN5/LxUQ88XM
         Q1+XSxRrxbGT5WBEz4zdsJZIJan0/o7Y+I/9LvQU0DPhJSHp30dZ5PchOMtXYIXxKZ/R
         YF/5Qo3C/79PCrEqnjC8OBeTvFDpDy5x/tAEFfzJRn6JhG5GSjcflP3hzVzeK3HoiHfH
         Ozp5C+NvYVEzXiTl2iwXUtrxSkt69MMmkE6w7n39Kw3eQMCxm3JP6OIrtxObk7drT+1T
         vErg==
X-Forwarded-Encrypted: i=1; AL+hErF91Thqd0xArbPWQH4xobape8T7G+Rwz7vgMbm+asTIYXw/+Jc6OhfUtOu0r7qa1WLSdqNA7p4P8TI=@lists.infradead.org
X-Gm-Message-State: AB4q+uGukSK+F+q4pAfBNrNkMx3LKa65K0RsrYjbZ3qN2TyDfc3jiJPg
	WdY389ZekS18k73HqEc3T9nHEmMScZ3cCBesr6la+o15xLrYdI402fRBK6qpBzbRAkFVVlXLQij
	qkayN04a4M3KY0cV7y/j66oTjIAVkGo54FWNpYEbdWvjN12v2j5QgVIoVA/hSYu+BY8GG
X-Gm-Gg: AZFdTZc/pR1PnUNMJBSJvGbGavJwX9jczjwwNN6+sMZXkNuyjF/VUr3FF90fbwFxt6Q
	BZGmZMKPmuvJR7Mnl+/WtEKfHC/i3umY9KqBMYV2UV8rK1R+kend5CfDljo6C2ovIm7GZL7abxx
	0liL0BEfVNW52OTeP4UsIAf5RfQl6o5I91IfkAZYxT7C1XvWZoSTOXDlU5qPy7xtQIFye+62urp
	02Pnh8WPu5EXyppLRsyyZdODGC+6tIl0RoEFG6xDZ2jauX+P1WqNqZJsBtx5oVv/Yd+2sAmlkLg
	zzGSNOO8d6aTBB+Q8R4pKdimFlP4hjB4D/YqgS4EUX287voki7jsR/D7AXbJxkrkWzEom5/NbR7
	x8vPknXxqgDBU+WIDgtFQna5gjW5jKu3294+WLHEStijPsI0+7FX8K8drTjK9HlvME7Di7hRV4O
	rcrVxsHZrsW+m4V5SwrtSs2xPUfEy4ZFM4h6wddrhU6n5utOS/EJbwj/U8lz6PLbTt5nx+ZfSl
X-Received: by 2002:a05:6102:f9b:b0:7c3:a1c6:7a13 with SMTP id ada2fe7eead31-7dbd01e0bc0mr94447137.16.1797354905902;
        Tue, 15 Dec 2026 09:15:05 -0800 (PST)
X-Received: by 2002:a05:6102:f9b:b0:7c3:a1c6:7a13 with SMTP id ada2fe7eead31-7dbd01e0bc0mr94432137.16.1797354905498;
        Tue, 15 Dec 2026 09:15:05 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c540272446sm599808e87.10.2026.12.15.09.15.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:15:04 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:14:45 +0200
Subject: [PATCH v2 07/14] phy: qcom-ipq806x-usb: disable the clocks if SS
 PHY init fails
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261215-msm8974-usb3-v2-7-355309fd8af2@oss.qualcomm.com>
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
        devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1124;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=xqwui3Hv+0q9C+pICixwNPVjO+uc9vSK7GIr5Kr8iWg=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIXWGdU94GKTZOtVluIxyg7YAUHDR9dqpOord7
 sEvvyh8xK+JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayF1hgAKCRCLPIo+Aiko
 1VFUB/987JYqHAlaC+MAcheIA8PKAZuckMGRESZiKYhyU2u2bF8rDW2q5wcurrsGxB7eTl5Ugr0
 Lwdk9ewmEke6wK1X9kHFOdlJ23f5dqtabUs5ZNeIrFqLKHALfz6v4N+9QI8iKV4u5jxTc9p5pIf
 B3UxqsZ7pj8x1kVa7a+EIcTDnJA9od+A8yVGgLToEHNOKGz5rB5528mT6c+5me7Go5qSs4jIWBh
 y3r11TVZRr36o5jE0k32LbJvlRAdSvC939kvFNlUOuDq6llpXl0pE0jH3ivv8NKfCNrxsHiK1M+
 /cD9lxnXM5vlG6svULsMsnsKYkpvVriT06aOEbVV7R6bj4gF
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfX3TYVlajl5AK4
 TgFRDfhd/dYMVgmYq9WLezPkKfnkwEAGi/tIkGY6ZGPhSdxQ3IDJF01Gh+2bsi+cJAazYS/MZNy
 SJ9ZnIQOT1V0SAHt8rTNXNutiWF3zmA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfX+2vPPzIaaF5Z
 UPAR4ZlsaO4GS8NDE+hAHf96jcJBIax2OzYdOfxx72YxsN4DKiC9UEYLCX7roZ8ks/8pADI2mcK
 d3eLCJUaUaKnXebdBIq0rLDByz7JEVLdQWwZ3mQeJRhmhKor3yoLgPUMqSxVT9DoQM2SF3pSE33
 S1coLx2kNK/5aydjvTQXkzwS0QGzlZJlk9fnLqFVZkTUhfeIYZift80GyfhnQhn2U2FxdsEs/vQ
 NWkYaTFXneml2YOvEBszC2OeJN+UtYLNzTmQSdUirmhFgTV9P1ljalYuNAUJ4OVnP1ivbTajHIX
 4l1qOUZYGm5wp5TFJFL9zwJxbmW8xLzZvj8bG9Uiu6G6cwnb9BwZICeEjVJMqYn43j5RU7XDVbd
 hkZqh70iNO1KzAyXrKohH9S/W0uEIu+sM+sR1IDFLbn61FA4Qb7Ag9DG14AOV/vXuae7pEsLrYA
 jZ3SfxktGyNzzKzDKXQ==
X-Proofpoint-ORIG-GUID: Nc7a7AS53zyX9wcumnU1iuyaKddvs3GF
X-Authority-Analysis: v=2.4 cv=Cukq4X4D c=1 sm=1 tr=0 ts=6b21759a cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=7cdd_q9q9pyEBlx4mZsA:9 a=QEXdDO2ut3YA:10 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-GUID: Nc7a7AS53zyX9wcumnU1iuyaKddvs3GF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150068
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_091510_048257_60A30F92 
X-CRM114-Status: GOOD (  12.17  )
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

When accessing the SS PHY control registers times out, the SS PHY init
returns the error with the reference and XO clocks still enabled. The
PHY core does not call phy_exit() after a failed phy_init(), so the
clocks are never disabled again.

Disable both clocks on the error path.

Fixes: ef19b117b834 ("phy: qualcomm: add qcom ipq806x dwc usb phy driver")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
index ede53e1de00b..e90a1383d435 100644
--- a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
+++ b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
@@ -422,7 +422,12 @@ static int qcom_ipq806x_usb_ss_phy_init(struct phy *phy)
 	usb_phy_write_readback(phy_dwc3, SSUSB_PHY_PARAM_CTRL_1,
 			       PHY_PARAM_CTRL1_MASK, data);
 
+	return 0;
+
 err_phy_trans:
+	clk_disable_unprepare(phy_dwc3->ref_clk);
+	clk_disable_unprepare(phy_dwc3->xo_clk);
+
 	return ret;
 }
 

-- 
2.47.3


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy

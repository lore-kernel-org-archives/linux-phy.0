Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06982606A32C
	for <linux-phy@archiver.kernel.org>; Fri, 18 Dec 2026 06:09:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ysdy298o;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DM1SqYpc;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VpappaTX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=x20XVRC6loxs9KcQ9jLBRK32AC9vXCdMqLCoy7xqsLQ=; b=ysdy298oUS/7npYJGELA2fWpjq
	+ChKmXKo/3t7zypH72l/LaJsWl3/a32ck0jgSjY+3XbaCfmIiwGcTRTocm4knxkQtcz6qm0uAV5aQ
	IRMg065hAyxpGFZzsnmPCqZY0SDzf3BCIjwMSnoR5KkGQ1vBacgHrwUsEuaR0dv2Av8WLEFP6NBx2
	pNaXM8rp9auSYeN+2IIOi8mLF6onIXDtsPpL9/Ed2vkMJ8PCZcMgS3UILDpOcwmEoqJPobkDseLWM
	SUaOQEYrGh1sGrNTdiA0DANRCKR4an2zx4TVAF2FHsVsaxdPLPdrD874nxquhSnlM7kXAlRTu9t53
	+QIQieuA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRAA-00000001Hn0-3AEq;
	Fri, 18 Dec 2026 06:09:54 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRA7-00000001Hl5-26mS
	for linux-phy@lists.infradead.org;
	Fri, 18 Dec 2026 06:09:53 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3bJ261305356
	for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 06:09:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	v9DbLmmWym20ebRe9lFp2hdSk0vETvl5EqI99O8DzNM=; b=DM1SqYpcWUBVXwDD
	hHBm/vLegkjFlbmHysgbaH4QrLSfGwwyhW27GkkjKLigjha2yYOhH+aViJQHja04
	bruXSC1Hz07I1HnsIO7EiG/evNgHtl5qgAqUdFGbCe/IqL8KiFJTeZ4IZPmDPhzH
	CB48Ef/9YPMfRVzN0mUkmGgI5BNAMqzGXDqqaZJt9bmLeBMJd6zZS0NSyq3sk+Be
	BLl0j3d2QVc7BxYfrQmzuQsSGgfWEi7NEjg39o/aWpr1lB1aA0JaYrjvF26ow7NQ
	0+uj1U/9nWB2+6aCvZgnidv/ijvTB1N0wBYNTDHvrtN0UzgEfc94JKkYNRRIdth8
	b8KHXg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a144h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 06:09:51 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f3969a2a7so281768885a.2
        for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 22:09:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797574190; x=1798178990; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v9DbLmmWym20ebRe9lFp2hdSk0vETvl5EqI99O8DzNM=;
        b=VpappaTXlZxFivqRlVA5dOfO0+6gaNEFo0XkJJIISCoN2z9s/hLwqcNli8Ewr0DSYM
         8VDwhUZnZSOUg+pK0xI6m/Udc892mYwNFGT0EPSwFBOB/KOSdiPkO6yPJ+IcfLVQNojF
         QP9GumnlpTBaqp7D+VNf6OFIInGsLaM21uLCEtZT+MvQ0ejYUyEMbPLzhRcsn8UwVDo4
         Wt1HpsdyXjuTXkhz3Njc8UnfcZTn15WNka9Bj0BQAKMHbK/l180UfqMTx8rBYpJidrD/
         YoWuAe4bOUK1ZH4miLyKGYYvWPCQcS4rS3L+2dGXHVIAAIYBa5WgyTCu/Bb4YolAp2br
         QAuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797574190; x=1798178990;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v9DbLmmWym20ebRe9lFp2hdSk0vETvl5EqI99O8DzNM=;
        b=ToZJ6dXRdmwMOIBrERU+B5npjEd3UmxDMpwpVHPrP0jPTZUU6TT2WnwMyUBkjXlk7I
         ZKrH6hnq5lkJekt7CK1yJjrQXmt4kkxkzju4h2HvbJWwz9s0x+snK6x2olMQI2EHhClr
         pKUQY85WJ5UPEvSSIo4Bzwv15NmqacBVUiR55ojsP1bcwi8G+VsExcUEe4wEp0wuN2q5
         BDNvKbGsmUz8Iq0CUy9eK+J82B5VQPl8GlXuZCqu6cC2t1LoT8m3IACT8QLJ8x27e8vt
         se6e7GDc2XpZ64boe0jLNDoMtdL7iaTfs3XUNn8Hpq66ALFwHWOJtp36J0z9Mko/Zcxa
         ZInw==
X-Forwarded-Encrypted: i=1; AL+hErHfLjEUpH45+hWVJhWxa7/12qEvasQhHyl8zoqB30TkIS7TQxKtKTnI5x3cHExIJtuQkjt5Rw4cmAA=@lists.infradead.org
X-Gm-Message-State: AB4q+uHG7wpgAK6hdPAUYa1kTRfh9PYVG6peiOA+c286qe12isneUa6J
	vqElnPJDvAHYcsDd3+GHPw+Onjl2i+iy0IS86SSae6Yytf1iIkUSxUTnRoXRyJd0RsdGWkU4yqf
	eBPhS5cl3kLFEJLNw1GU3wJIE1LKp1VHtcHXtaIfUQWF4WuTLlbe0fsF+PxFVV6vObjSG
X-Gm-Gg: AZFdTZcrTWe7vFC9pM7NGAFgXOiRkOdHRWON7m8hvuPI/vH/sDLGW5f8espn8/xMJ90
	33ycPQelOq6332n52Pnvw4HOBnLXnpB35BMag+ZYO2MnixCX3vZqSjon2wN833AIqUCNM8TP9oy
	hSaNVS2UaaOnV7fLLvGL91IheOIoNWVejWnBEubGF4XDS+kiSl/JCvG/6phVURB4DV5zl7ebEgn
	rnH3mVrCYXCpoUuKRVFypezXyqRdNPCI3USUa/EjfJxg+k3J+hRIin8VuSM9/l/bAigDv+fMKUM
	n7844hkRnr2K2PbYRiWrlmGBbM+LytyPtlKDNy2EuAjYvfBRoQO6LxB8qCkvhCf3IE3nDfZJoah
	tfM/GctNHTT+FnKBnhZEi0cEnA7QY9bTXgg+jQZkZx7myDJeOJq2/g//amPpfDPZOFaIgC2G+bE
	FCy4B1aOXxearfwicwWsVBVRdMQ9yJ22TYEQXuq0YBUK3QIuhM0q0N0UUU3hpcUZtNVUB3/wMV
X-Received: by 2002:a05:620a:a90c:b0:94a:8f4c:7d97 with SMTP id af79cd13be357-94f12e8bb3emr608982185a.51.1797574190047;
        Thu, 17 Dec 2026 22:09:50 -0800 (PST)
X-Received: by 2002:a05:620a:a90c:b0:94a:8f4c:7d97 with SMTP id af79cd13be357-94f12e8bb3emr608978485a.51.1797574189474;
        Thu, 17 Dec 2026 22:09:49 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043ea42sm2219398e87.78.2026.12.17.22.09.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:09:47 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 08:09:24 +0200
Subject: [PATCH v4 03/17] phy: qcom-ipq806x-usb: fix the SS PHY
 TEST_POWERDOWN bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261218-msm8974-usb3-v4-3-c57330e55b5e@oss.qualcomm.com>
References: <20261218-msm8974-usb3-v4-0-c57330e55b5e@oss.qualcomm.com>
In-Reply-To: <20261218-msm8974-usb3-v4-0-c57330e55b5e@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1309;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=dtQT7W6sXZEnLa011dBIa0Hd6meN2+dKj78WXfvw5GU=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJM4cGQ53jFWDI+50zvxHOw9UVZw7Xf0PP6YMe
 MLqpXtYtCGJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayTOHAAKCRCLPIo+Aiko
 1byWB/4i6cd5l2yW/Nxhgspmpj2LgpfUU9D8je2oS2VpReb+7KTU2hGHJ8tuDz1COtDHyOP2Pfp
 5U7Hwdd++ZQ4juYYnh8Mo+VxIs/R9oBWMHKjofGBQxrFlPKqIJ50P0G1H8myPz0ref+K9rUbotL
 bUrlYvbJb4dVVQHjXG+zcemkV0mZfdGbNt9PmDTfIk3pCAleRlWnBrTRymrOK4W0+BFJH4Y+V6A
 3tkBJ6FAV1BOl4Or8ZWOR4uqBOC3Yt2TIJu3+v/Cg8mY5zBmDbbSXfHyDlUyt9c+Bs3GqC2QW+s
 9C8zMkSsgCVUMquqGyG2Bl/YbUrpzMzgLRv1M3ZfTTGlpwuM
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b24ce2f cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=dvWP00IZLZjrm0WsKW4A:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfX122SLTJ8q0Bi
 QAqL0vSd+4JcBumjEzlN/nbFJn1O4GfSC+gWSZCMcUQdhBtO8tJmvcyCAkiBqhyaiL7UKnlM4d3
 eT3WJnak7zJfAaXo4o02pYvZL6xdu1ji5JDbqP1SvVJkDIa/s/yaUcunUA4q2Z2dP+Yj6YptS/R
 EkqoLyWH59Ja/sObBXFJ+WMm7iCvJAVG0aE1A/jb3cMKqL26LvZdZBUmFjsirPIOL5LqOhEZlm1
 8U2JtRkktB6nEKTiCUaMwUO/LwChml2NaIwXg4J+GSlu+cEZ2rMtuEh2NJkN0iRYigzd9XZCdfT
 JU1Ft+qPAGkMPr0JulpegvHn05LzEOe32+VxLMByF295yQHiE+OLPDElAiAGrlmGqHmoLJfHwKT
 yz8+rQYMT1Js2QRv5WCEldR4R0WLQYpbYM8tcIphJY4/xaMHVpcIhNJOPfVzG4B4XebbvcQdjF+
 Rw7VrHZVoh3BtubSlrA==
X-Proofpoint-ORIG-GUID: jdcbK3evIprw3klT77s1ldq2esO8aYun
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfX5K8J+vSoDr+d
 thVLub0AW0CgT/dR8OKvVYzjfL7Knc80esj7wA11BjPlOLA7iIZ42dzAIrVYFd1QZIgqy7p9/0X
 NkaJPMh9GzK3XohQ8CzcFi4sQgnr0oA=
X-Proofpoint-GUID: jdcbK3evIprw3klT77s1ldq2esO8aYun
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180024
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_220951_544300_9A4E2439 
X-CRM114-Status: GOOD (  13.96  )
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
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5C36606A33A
	for <linux-phy@archiver.kernel.org>; Fri, 18 Dec 2026 06:10:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ka5yL96a;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K7Ec63Rk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Un2picxT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=9m5g+J+SmtdASHXHN44GVnrLZYa6ReG0N1xYitHZpa8=; b=Ka5yL96a+bgxtplEHz0/dYlUOg
	urfW++Yn2NCEmPOzonM6Kme4sdfGtNOWTL1FGs75N7d0c7cZppNY7vY4eQEJuJjbw5v4qYcZuZFRb
	GcYL6/HupDiuMvcsjVm4969uEvrPnAOIY+kxAzJTZzBIVeXH7xZdZOR6dy16OMfBF7XcajicN2keg
	+u/D6M/1PotJJaZ9glV7YXoDUp6aeUw6cwuXfwodkz/8C3NilZP6XfkdwY5Ru7rEE9nmuNya5b74y
	SvXkQDAqaOke1IH6gWs/sJPzimcZfusljwQKl0g1WpjD21ZfGlqZgTWixz3AiQrTQrNSlFzFa9o+V
	TIrZ8flg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRAM-00000001Hsn-1k04;
	Fri, 18 Dec 2026 06:10:06 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRAJ-00000001HrZ-2UZR
	for linux-phy@lists.infradead.org;
	Fri, 18 Dec 2026 06:10:04 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3bYvB3234053
	for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 06:10:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZORfFSLAZQ4sGvQO9+kgqSDV2vZFNyFmo/6hzZfoqIg=; b=K7Ec63RkSu0fCIBY
	fL0TI8BzA4HTKPenc6s4dBb61riSgRlyoxPbgCqlfMzxyJq3zYoRi4DSnBRruxs8
	XvjKksRl3hqr0mVkN6xlKgYR6WKUEr8zBFp8ywZRRtKAlBHmhPatRtPY1ApA4DkC
	sBbnTYaVNApDO//N+jfwMa1v+XaclwOW7eZBfD4IN9JnC4TeC6ORpOCwitesm3l4
	WpjXmEgV3sd9vntKYi2KpKLgtgEohb9BPu5ikVw4BlttdqYilJzsfwbM03IuCM8X
	f9Sa5T7GLozp4xUEnkySGnnU6QRZXS1xt8HF5QBTxEMjeflqYRFumJReBIL0P27O
	sJtrMg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90u95p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 06:10:03 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f3969a2a7so281792385a.2
        for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 22:10:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797574202; x=1798179002; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZORfFSLAZQ4sGvQO9+kgqSDV2vZFNyFmo/6hzZfoqIg=;
        b=Un2picxTbEk4vdeeNMkd8+ym3jqjP8acRwA1An6yuR402t2p80bDmMjHhqBO22PWao
         J7ZZf+TMLVR3/NhZpB6H0kEC3PPBzXFOtzOpFKDNbq8p18MvIXzbClilBt7vAx1ARCi5
         QKEwtVleeSPxMCsJuqDQPNWMXGyHCW38iOa+fmu1uFZZq3HaXi1ezNLcOWgLpc+S2bVk
         MaF6sE9glmtfIDQZ3i9izQWXdIpSGDPuq2d+af2S45ectQoqiHDkKKXxnZ+19+Ak1ESs
         X+NwGP1sQ+LNy3pwjcqS3FI427+A0PUwambqpOsQfSZhzezzdwSI5pnOMSHITbEdrh7s
         0kPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797574202; x=1798179002;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZORfFSLAZQ4sGvQO9+kgqSDV2vZFNyFmo/6hzZfoqIg=;
        b=U+i8blH9PmCqcQCsa9UrmzQqgEuxNTowKvyXQCQmumoUKg7NJVDO1Mj/iiEf48AN2t
         QX37TZRIgWEgZH0SEvlzafLbdYOLT0kI4XInwDYXhdyrbofmVRmlrfXAdCugqCIle86a
         9ct9hNoW9EF79gCFH6T5z6pr7Vhz3kKKRDW3/f9bmB48jVZ0vZ9JrN9MW6S77BNP8tWQ
         XUqk7JTxSgDUjCuLuCOWFVP5seWebl86Bd3OZvn7IO91IMe7PKO2eWqrMNB+AQ4VD6qr
         tKdfxGc/QRpg9ue2+mjbQvXqZ+ftjM+j6+DSaqsYz9u04BI9QGn7nb8u18uq9htomtFX
         iPow==
X-Forwarded-Encrypted: i=1; AL+hErHDVVlnZ85DYHSJ/mWAzBY9agcYCZIJd10KtJVemv/lH8/34NenYu69Zsaw40TAADl+R/7do4kxG+M=@lists.infradead.org
X-Gm-Message-State: AB4q+uG+sdNLG+FYI6KKV4VnrfOR1J6lux1Kml+sAaxlgUA83Mhl6x+3
	n2qCMMHfKJveUb7wHKCPJqG8jsJHXHFMCdkiV/J/ZlGgalxz4btc0PvvoquaC40Bxj6xwGFtlfv
	JS9YTfnvw3nUoK/LzlzPQ0wBnZ6w8g8eQkxLVCrKi+9hK/puqb88u5iASvpI/i9wpFf7B
X-Gm-Gg: AZFdTZc4IsmHcmQ4uQou25ODvj0/12unPozG24Xd0PU1h66MQ5muaE8MQTKHlUq/Unh
	l+jHhbIbFAUBVrIYBQi2k0E1ktaUVAS1NGrQIXj24ArzAcj1M/tAWOYX8OAAvGBD3rndVu7I2Yp
	wP6H2qlMKk8OPnYXczTTUcztbV2zU+CitrwJoIaF2X4rthpf97Cbtxhdn0+uTb39Cg8NyPdecxI
	TIhJ3jgiQA0pmC03+w0DERFfEcQU7K9xdaa9ZTyMXmmft4SU6Lk8yvZFiLRHuON13eBpuT15bi1
	G1pi8TC0PDdv6kMtDkbMeCjQBj8pTlMfTHSRK3+2WM0lozi+r2MQRPNoi/G6m3JjyAZNALV/nQt
	A88iHbvFDEYBhcGEz+PL+SEN8nMA+Brwh43fQuN2zroWOlTwHJZTfhaCMLqd4zNlvrBXBYoeogg
	aQ/FZWRSxIEIrqh+GRmEmzeplRdMzU6llq39lILEC43pf200TdS3FA8L/DsFYxsEK9gsEI3uCJ
X-Received: by 2002:a05:620a:148:b0:94a:8bf:19b7 with SMTP id af79cd13be357-94f11c0ddc1mr573682285a.18.1797574202051;
        Thu, 17 Dec 2026 22:10:02 -0800 (PST)
X-Received: by 2002:a05:620a:148:b0:94a:8bf:19b7 with SMTP id af79cd13be357-94f11c0ddc1mr573679385a.18.1797574201478;
        Thu, 17 Dec 2026 22:10:01 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043ea42sm2219398e87.78.2026.12.17.22.09.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:10:00 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 08:09:30 +0200
Subject: [PATCH v4 09/17] phy: qcom-ipq806x-usb: parse the tx-deamp-3_5db
 property as documented
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261218-msm8974-usb3-v4-9-c57330e55b5e@oss.qualcomm.com>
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
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1490;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=r/snamODJKACsV7jDnZeNDAZAxrf55bxCsJNWYPYIaY=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJM4gJg/uX48+ujx3V1caF0SRfbDOcXFKZVJUa
 IqTh+Ok1iuJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayTOIAAKCRCLPIo+Aiko
 1Z1fB/wKgjMZ1dqJYllthj+tk2jC6ptZUfnaMFO2jbrc3veMXXuyretzybPvgux95RKukv9jExI
 s+Wd9udQj6jKS23uNxSlfLeDovd8u+BL//o26vPAYAVP2xR4wKdp3vSkWAYx2KHoQ8BRtnFUqL2
 hoMgOwejlLCR5sPX56wtXhzhq7h51zzguD3upCGX1p2iCXED8sWjRyHE8q/wrQWSqqoOmph25oF
 aoYASu/enLILcKn3YwMupmjPf9EvDYMI3VuQ1CpUQfiD3MTtqJCbxXongA7lIy3ORE4/l7RVtao
 m31OE2nkjn8nXDa6SZ7XPO9c4hkm1gVUc/CnVEbXv6GezOSe
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: Y-1zcl7uNGLEHdF6VMqh-2R6JIBVVQVf
X-Proofpoint-GUID: Y-1zcl7uNGLEHdF6VMqh-2R6JIBVVQVf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfXxspokKnnPe9N
 LSP/QrxwewNIKkmRwuE7jNOZfpsd/evOhz/5sxAHQPSuyHDxkswOE3UIgirX4Fs6AdOPwt1hZNt
 cCKAB7kbrBOkjCPVnHHLC5BAChg5jHj7PmaykRpw6UNevSnfPD/toAvZbTw7+XdXQfXDGyNd2Wg
 70R7OOrH10PmC6kiQiA9qJLrSgTHHKoEDdilte+0RJtA0rddYbVQDYCEkjy8xxCpKrm0iRLC2iz
 wmJYPoBU74YZZBKDqXvlqKWcZqW1DNtrJ13EuOZYMygWD+7Wbr/E1dFhN07M/RABqZC3bfAhED2
 MGJiBpokeytMo2sDyEModBsjatqa3jknWTCE4DCg/4BxeBfYqMqHZwcgvKPmuFPS5e0fgTNoBvG
 Yw2kDBh91rrJVQbfNRhPMoccCrNwYtmBUqNe8Nx9WwEnujyGvclGdjc2AWB3G5WWeOTALNxZAzy
 nNP7TRms06Cvx5NMwrQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfX2DXr8hjomOfY
 DxahQ4TD5v9W8tligsTMQw+sWkjkIyUFgbr4jT6eyAzDwD18BrW4K1Q6CWDQNaX4z6zNFJVbO+2
 26avI/ek3vdubqjjvtkBe93syeV8Lyw=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b24ce3b cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=l02VEh0-TEfkkUfrjp4A:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180024
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_221003_647145_3C046279 
X-CRM114-Status: GOOD (  13.87  )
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

The driver reads the transmit de-emphasis override from
qcom,tx-deamp_3_5db while the binding documents qcom,tx-deamp-3_5db,
so a device tree following the binding is silently ignored and the
default is used instead.

Parse the property under its documented name, falling back to the
undocumented spelling, which existing IPQ8064 device trees use.

Fixes: ef19b117b834 ("phy: qualcomm: add qcom ipq806x dwc usb phy driver")
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
index 3d8c6c1ec7fd..1a0531d5edb8 100644
--- a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
+++ b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
@@ -526,7 +526,9 @@ static int qcom_ipq806x_usb_phy_probe(struct platform_device *pdev)
 				     &phy_dwc3->rx_eq))
 		phy_dwc3->rx_eq = SSPHY_RX_EQ_VALUE;
 
-	if (device_property_read_u32(&pdev->dev, "qcom,tx-deamp_3_5db",
+	if (device_property_read_u32(&pdev->dev, "qcom,tx-deamp-3_5db",
+				     &phy_dwc3->tx_deamp_3_5db) &&
+	    device_property_read_u32(&pdev->dev, "qcom,tx-deamp_3_5db",
 				     &phy_dwc3->tx_deamp_3_5db))
 		phy_dwc3->tx_deamp_3_5db = SSPHY_TX_DEEMPH_3_5DB;
 

-- 
2.47.3


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy

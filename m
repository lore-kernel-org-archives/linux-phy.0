Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECE76606A31D
	for <linux-phy@archiver.kernel.org>; Tue,  8 Dec 2026 03:47:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NeyWJDIH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EvBDKRHH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GTVT52U9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LcaM1kkXHeffr+MMOZ9ykt0HNHrDMdSOSAGabPI0uZg=; b=NeyWJDIHTEDaK/UnmGlQMFalmO
	9+pNhqecw1Y1d/G4X0BTtb+OCjxjWzmuPJx40CHUabJSK0lFLKZf/XICFclzjzXKu+xVXYNqfErqG
	ZLTHdD221EyyaLtKfZktLtfo7PUvUR10Sa+0XWd6GTTsJ1lJWnK7ru6YW1/ayeKkDyBENWwRM1rAp
	zfhopoW+6/4rJ5gTcX6ZZhXVBQiMl96Pyl+y6o8o0+dYh93RmFEdm1/O+RLL2NNVtUP5VlWaBl3oI
	PhRfnsVRdFYlMFYjX76psCwf4qYw3vbmO8GASQ9EhWaVHBn+LV/GS+swzoP4yBzs3BkQvyRuYvsF4
	cukB/47Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xamAQ-0000000872n-301J;
	Tue, 08 Dec 2026 03:47:02 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xamAM-0000000871L-2uPZ
	for linux-phy@lists.infradead.org;
	Tue, 08 Dec 2026 03:47:02 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDL6L1299506
	for <linux-phy@lists.infradead.org>; Tue, 8 Dec 2026 03:46:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0/+Wa1AE3FkjzKzsjfEGbCUZuGkJ4th30CL06wkLeRI=; b=EvBDKRHHV3mnXC4w
	VOso4AUUpKlnsn/KixPK+1uiDw2XKhI/Ja+TE2ccC0Oo7jWsU8JMkedBB7fUDApl
	Kc9Vwl/1HIV5DPSV8OFTmEuOMpCb91a9ySx+IfZ9dvcTHyAPqo0i6BTwdHD2ePrU
	3/3l8phBMFq40ku/NZC878SoNTmGxfQXsV7eJVN0lCgBG5es9pIbZthIXavMQ3Z5
	LleWyvDCDBSVbFi/mxXx/ECkERvO4IZKQiVJJVPPYd/HXW1hMc5BWQlHKpNmrdqm
	+HR4O1vamH9cu4NKFVa11hVOUx62dtYWFZFC2oneSQf2Auloifri2usLSXkuAS61
	vUVD+A==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduewbtqs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Tue, 08 Dec 2026 03:46:58 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f0329e57eeso3737575ad.3
        for <linux-phy@lists.infradead.org>; Mon, 07 Dec 2026 19:46:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796701618; x=1797306418; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0/+Wa1AE3FkjzKzsjfEGbCUZuGkJ4th30CL06wkLeRI=;
        b=GTVT52U9gvxAO6UupW0k6aYviMLpe5LVHzNn9Q7aLyV2TBZ3FtHLAFINctr8AbfiEF
         n8qyNBGl104aHn1oRgfI4DnD7yr00oWR80ka9c7y8jMLuNIFaKlWlkHsPKrweo+FOSOZ
         Q0sH0ri8UwZMXr+VM04LmQFMg1DoM+McYYZlZvRdRWVAwygM1s8XSGmEfa0hopAeGQmW
         A3N4AN6wpCBg5n88TVkspVjKduBRxZ2RxgpY4xP0UrnBT4EW2qdZUZ0ZEqCWVbWzeM+e
         mGgX65eXIPcBoNag3lmSbFfges4dK0d3E+h2uXq1A2wwAtYPqnATPntCxIsy5v6Jdi7F
         CL/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701618; x=1797306418;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0/+Wa1AE3FkjzKzsjfEGbCUZuGkJ4th30CL06wkLeRI=;
        b=jGSoY5lQFv9aMZWpf6zbn5SmAPs2zHNDeIUjqkxaRktjJ0zZDp5u2e/C+wUnabpkla
         fvvWsBejc2i1FIBOB+uFYJ4MUQNm3RAG5Ex6njDe9nlmnifeNl0uUCFc1mbOPpnR1/pe
         Aiu7qfaA1HEQimGG3NUk1kAHm7FupyBGrkL3nU8iHXbOP6pcXQM8/FbEhXvW/V86BW7v
         ZrskJpGVRa71tF6mO8v+jZWk4PYV3dPaQv1s3mrzDo/rRDRfVilEGBdh2nj17ZhysyzZ
         /NzrTAWKrjyRR3dKZ9gZ3OugcK88hQz17T+YUWoRlUjptp0jETVd0SpUYf2SzG2JB5pv
         wCpw==
X-Forwarded-Encrypted: i=1; AL+hErGVJwe7ZDliz+hRxggHlHF+PGfdmO1hi/1I3CnBODGigcfdpYrNH9h2A/GN23AG/PHfCtT6RsGZn/I=@lists.infradead.org
X-Gm-Message-State: AB4q+uEpjWbVz7dM18BToCOWlNOizsLEADxKAtidkqZ8wpNBmqd+Wbvh
	m5WjYpvMiiHIginZtNqd2IbtEDuzAhOmUkCI4rP+/Lat60V8+rO4iCpAygkSnKM/043vGLf/XAF
	DE2tJJUgXoSAlfiKIw7Nq/Omfn5c7BWE9VQKZcCbkO9/jt69ZueTI3t7dwcw6ulDY1ml/
X-Gm-Gg: AZFdTZduxVFsnAVDrE0P7fsxtWRWmkHG3Feura4GY//nvPAXB4EJxC19PpIxyEkBkFY
	fCubC3+x6+EuVSxKcCtOOYg+TjDviPzIgWqXftgZHFPiZtWTFRfal518sKiJ2M3/A7daAoyTiMi
	YWMzX0bQmU96KAmQYJn05ptNY5Ja9ijZcTyr8XQLfxpDb4Nsi5yMa1vMMdNkGGI10sn96OLBh7t
	0soLRAeLVHZ0nHbSO6keCPJpf3F68sC97Af2QPDHQpjrSZUTBFTEr1So0IZfSM8i2NMf5lmU/09
	ZTki8Oe/Q/3Zmd//RQB+cCV9L5xDC72Rp07ojOAOsPvob4MAYZm6SYw8GCwUvXUPrBkn2bkJCmN
	tpJH2DrWRs96hsjINxxVJ+itzhMr9Ysdk7+V09vZsVFE+6FxWmJBhqLTflnbVD+dsS4kWP7wm+s
	dWd6zl
X-Received: by 2002:a17:902:ce07:b0:2ed:e22b:77a2 with SMTP id d9443c01a7336-2f1ba225c8cmr113468885ad.55.1796701617581;
        Mon, 07 Dec 2026 19:46:57 -0800 (PST)
X-Received: by 2002:a17:902:ce07:b0:2ed:e22b:77a2 with SMTP id d9443c01a7336-2f1ba225c8cmr113468645ad.55.1796701617122;
        Mon, 07 Dec 2026 19:46:57 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b793f321sm58800275ad.46.2026.12.07.19.46.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:46:56 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 09:15:57 +0530
Subject: [PATCH v2 6/9] usb: dwc3: qcom: Add support to keep GDSC On during
 host mode bus suspend
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261208-usb-pcie-gdsc-suspend-v2-6-9d9ef2e48434@oss.qualcomm.com>
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-pci@vger.kernel.org,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>,
        Prashanth K <prashanth.k@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAxNCBTYWx0ZWRfX/6DbxoZKGA87
 /cgN8ZYeZtQO+MVoUrtxr9OuTcz1wEhibMipOZHx2a/bdJnV+j2xEmyw3LgqnZcfW0inHx2Zl8c
 AzVLVF9omErSto4WdAcKcmAP/ipKLJWbGz/yRQtDS+cxl1O1B+zv+hPO29C7CHO71pe25EllHAp
 m2MutYJJuc75/1kCAPRp8VItcSoSSSvj4j55Bl9O1isRzYW/qF1lzj1lVnwOmbd2nZVRbMeEoEq
 CwzjqRZshHo5sD0H4ShDqFlUaCuKQmuHFnyZpIR4YKk6luOQW2lWPwSr2qdYT3gptLw71cmaxza
 vFP4zsLjqDtlS+FHvga7b0GVO1CQ6rF6v/edfxHfasGNN2GLJI5ZDlUcaGRN9O2aTc2b5hz1Rlp
 TSBGk3ce5bbvhxKTfMPHtrTc87tkUP+j2OnPz6OvV4GgE5wNrxCgxS26kZsJIIF4rpgGwYuKW2/
 bdS86+9i2xEt1wiuEww==
X-Proofpoint-ORIG-GUID: JWLwHc3mHMMzLKWSden9xTAZpKuBg0fA
X-Proofpoint-GUID: JWLwHc3mHMMzLKWSden9xTAZpKuBg0fA
X-Authority-Analysis: v=2.4 cv=EYhd0/mC c=1 sm=1 tr=0 ts=6b177db2 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=g78jQFkTSXp5-VZghQ0A:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAxNCBTYWx0ZWRfX2sPk3lFadBTC
 I+1Ige/MZDvVfs5zy5S9s9ottrLXls+CPX2ShWXOuIDQeukgiLIPBFg+k+6vHRN4cqHHOTJyh0X
 2v81cQ5YIlM2+6cdLaqTluWCkR2Bn5c=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 priorityscore=1501 adultscore=0 impostorscore=0
 bulkscore=0 phishscore=0 malwarescore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080014
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_194701_033326_082677FA 
X-CRM114-Status: GOOD (  14.82  )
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>

When we perform suspend in host mode, there is a xHCI crash seen on
resume. During bus suspend use case if the device is wakeup capable,
the GDSC needs to be kept ON to retain memory and avoid SMMU faults.
Set GDSCs hwmode to true to keep the GDSC ON during suspend. And set
it to false to ensure GDSC is turned OFF during cable disconnect or
non-wakeup scenarios.

Co-developed-by: Prashanth K <prashanth.k@oss.qualcomm.com>
Signed-off-by: Prashanth K <prashanth.k@oss.qualcomm.com>
Signed-off-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
---
 drivers/usb/dwc3/dwc3-qcom.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/usb/dwc3/dwc3-qcom.c b/drivers/usb/dwc3/dwc3-qcom.c
index 850e377aaab6bca8f411f0bbb6f8dda5de8baffc..0b514a6b2869150807ffad28ef4c04da42bb4067 100644
--- a/drivers/usb/dwc3/dwc3-qcom.c
+++ b/drivers/usb/dwc3/dwc3-qcom.c
@@ -13,6 +13,7 @@
 #include <linux/kernel.h>
 #include <linux/interconnect.h>
 #include <linux/platform_device.h>
+#include <linux/pm_domain.h>
 #include <linux/phy/phy.h>
 #include <linux/usb/of.h>
 #include <linux/reset.h>
@@ -410,6 +411,7 @@ static int dwc3_qcom_suspend(struct dwc3_qcom *qcom, pm_message_t msg)
 		for (i = 0; i < qcom->num_ports; i++)
 			qcom->ports[i].usb2_speed = dwc3_qcom_read_usb2_speed(qcom, i);
 		dwc3_qcom_enable_interrupts(qcom);
+		dev_pm_genpd_set_hwmode(qcom->dev, true);
 	}
 
 	qcom->is_suspended = true;
@@ -426,6 +428,8 @@ static int dwc3_qcom_resume(struct dwc3_qcom *qcom, pm_message_t msg)
 	if (!qcom->is_suspended)
 		return 0;
 
+	dev_pm_genpd_set_hwmode(qcom->dev, false);
+
 	if (dwc3_qcom_is_host(qcom) && wakeup)
 		dwc3_qcom_disable_interrupts(qcom);
 

-- 
2.56.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy

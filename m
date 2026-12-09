Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C38D3606A32D
	for <linux-phy@archiver.kernel.org>; Wed,  9 Dec 2026 11:29:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PuYd0wTk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=gxM7EMeu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h1tE3Xtu;
	dkim=neutral header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TgEcynn+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hpTwqTtTkUlk55rZRU4oYMnTk7JrPYIqI+VFnq23lMA=; b=PuYd0wTk8TK+G3GYVphTjegwFv
	wARuuwF7S1m8TXRKFYahVH8rLtXLXNDGFLxYpz90bzck83AFBB9oURPgH7XpoxRVk4bnSmaFEVySK
	RuQuKMjEdchIO0karFBruMvjRZZxuBNa1YjlN8kaeIixSgDmH9GpxgTdM/EAReOUGImtVazLMPIMo
	yaR2P1X/9QPbmh/p/lAQzIKbECY7FCsSLgEEGbCzdilXgbgpfGTQVczfcc4qi13QAf00uScVe2j/M
	iQG5colbhNCnP9ZbtEibqVvcAyJIuqFO3d7a4wTrUz1E5pjgOD3PhuL7P9CcnXijrb2aN3Wsc2OMX
	n0Wjm4qQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFrB-0000000BpZL-0DSH;
	Wed, 09 Dec 2026 11:29:09 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFr6-0000000BpU9-1Qjd
	for linux-phy@bombadil.infradead.org;
	Wed, 09 Dec 2026 11:29:04 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=imUuFdj127w7OeC4IgTBIBkZLHtWYA8k26qAA5IjUKA=; b=gxM7EMeu7tDetJXZq9Y4I0ghN4
	kEOMmbvSKHXJa4A0poBtkSBIjzzc84S3Wke+kQrf18K5B/rhJzSwg3GNxtP6gPCOasVcyDmPhcGhL
	2C0t48ZmtQzkTEX1CC2BFontOU2q8ZG1cL8DKmhr21l/LUZUDxtEkrAPN1XTnqnY7f+l3aEkb0TqO
	SLCvIdxD2C6epHOP72+BfmTdJfa65ABoU23zzTo4cOMxeY9Fp4r6OHcqoz7eSWrK5XF547l44BYyK
	LzLboYg6IFfCNEAfIGer04KdwN/1kN4GwZ76e2Ym/ad65DJVl9W2KNPhPYBJRZ+HKbVdLwN2b3Zyi
	U5hgBmFg==;
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFqu-00000000dX9-1oiB
	for linux-phy@lists.infradead.org;
	Wed, 09 Dec 2026 11:29:00 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASBQY2324232
	for <linux-phy@lists.infradead.org>; Wed, 9 Dec 2026 11:28:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	imUuFdj127w7OeC4IgTBIBkZLHtWYA8k26qAA5IjUKA=; b=h1tE3XtuOdehxsV7
	GWmwgEn9nLNjt+iP5Bm2AgvVUHMN5/8W6Uzsnr1aPtDZ4fYt9ihU7ellAPZUeqBQ
	W8wq8XoMGZ1IbzobL1HOrQPvkl+hJWJBXBNwKizZAGzFLiQRXET13+lonm7+QfwG
	ODHmKslddplVY7Eza2IheI3eH+iRhc1gnyj+G7Dy/384MTVCfo8sBe9CNtS5vRU0
	7iomG83hliJe3c780LfygMz9Fe5ebcIClNz6IHgYulkmFnIxXvx4bfAfLFFVGaq/
	e+hP1nPivTa8+J0ShlFfLgt/9dKJA7GpsQT4wXaSLo6NUEbDGyXENF+J5ukEAI7P
	1CL8EA==
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf2amh25c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 09 Dec 2026 11:28:47 +0000 (GMT)
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-4db3db8687fso926137b6e.0
        for <linux-phy@lists.infradead.org>; Wed, 09 Dec 2026 03:28:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796815727; x=1797420527; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=imUuFdj127w7OeC4IgTBIBkZLHtWYA8k26qAA5IjUKA=;
        b=TgEcynn+T2BHPhA/2yuIJOBm8jQNufjEBq62ZhbPjEc3jA3uEokg49AvG03Vf/uiQV
         u05ryZSL5Iz7YSiPyeHkJYnFOxCxLafE1HjmYz8dIiiVxykg4k6KPFHd8/OtsU5kisH5
         /fwpkwcRHU1cr4HuFSwJBzmBCTh3+Y4w+4XeNRPo/HhQ8Mminsmx2xBw2lnszwSOOQX6
         j76iUmm14LO1C1Czb1CBWpj0BwC8aW75/LemW2RknA7cjn/DddCB7aQHCJi8mfMX8uro
         KURZ+XpRySkgSMEKQ39AE+BbgCFqr0E029yyw4AWE80oBBgAhW+QEcTZiD6N/xoULUb2
         QIeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815727; x=1797420527;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=imUuFdj127w7OeC4IgTBIBkZLHtWYA8k26qAA5IjUKA=;
        b=fM/VGGbpJE2Lr/O8/y0Fi/pTcCvwuFhn4eNfDPGR1sw4BTAkJa+hwWuhzPTqVfiNEP
         Oe++csPGPolj7NjyGczD5LY9jO0xJdxQrUGheKN3c/1+Xo7GOWsmN72JS9yshlnTGixj
         JIHiT/LFBWS/W4kNkbedvWRNwtoboqYPgaFJK6PzHK9M0LgVXB6QhaxLDTmAoXPI/GMn
         sKLnbeOWahRdgFq/phlhs1Ga4/+x2V0LvGLXxdq8aBdxIXps54u1wNw9tkqwGNxGw8AX
         tsCpWOXRrHeCPTYHoDLtJEQA4sE/WQQk5mu8dg77qhx0c+1DZZzI686Hbq/h20WlkudN
         VNiw==
X-Forwarded-Encrypted: i=1; AL+hErGN308nRM1GlVV7w/1BS6Rv92epNeOXG7IXgsiAb4+FbVnWEjahIGJ+ki0g4YzdTTodfzQ/28mfgc0=@lists.infradead.org
X-Gm-Message-State: APuU4Z/jeGCsH4YhpKs3p8DwNjstlAZOC6nnM+woorf7pg7uXoJ2YwIk
	VQvcmSmsrHinxRRMkFlZNRGweIbSNg+fQZDvcJcwqJ7SQeRaOQjqbewc8xf7vPNrYCFkTtYd5oc
	RT0/mLC/wngsCSRbn8GtlDk86N02EF/+KmFB4B0ADmape2KCkinfUnVoGecH1mdGtr9sK
X-Gm-Gg: AZFdTZdeZcOlPK1s8JDtVUEPWFJXRbGnuODF7p98v389sc02+lZryCh3WwwUMWD+md1
	Qm9/DxwD9SuXkHpjDOIXjzqyV90eF5sMntZiFHaF3IBiDoAoZ6Od1to57Yep3T0rnlxz0fnx4qb
	ji6PFjpWVePCUYsP8kAp7d4ULhA3L6q038WRQ2wqRX0kO8twZY+aYIIXbCg5jEdBv2+XtH4RnqO
	0IwaGnDBBCquBXf92e8iDih5P6/3oeSX7/w91G8B2B3sZrCrBxFTP2yw3UQ2Yo8UNogT4PfxDJR
	PDU+wZXrVTTW38X6nnnHuEOj4GDTb1dqQ5gaLnDp71E2DPzIdV5jdd7K9+wwtYdCI0eroOL4OwX
	K8HjwutE1DkE1wOxKMS5mCTHNYN87FWzKbzj/fZnslPKbzmh1HlCMiyzVxbSSajgpmrAGMuwjn+
	gYYpEnZ8xnm0vAdszKQWLH
X-Received: by 2002:a05:6808:4f09:b0:574:524d:f242 with SMTP id 5614622812f47-57f93eb0600mr1548781b6e.26.1796815726814;
        Wed, 09 Dec 2026 03:28:46 -0800 (PST)
X-Received: by 2002:a05:6808:4f09:b0:574:524d:f242 with SMTP id 5614622812f47-57f93eb0600mr1548755b6e.26.1796815726324;
        Wed, 09 Dec 2026 03:28:46 -0800 (PST)
Received: from hu-qianyu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f95dc28c3sm1412365b6e.1.2026.12.09.03.28.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:28:46 -0800 (PST)
From: Qiang Yu <qiang.yu@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 03:28:35 -0800
Subject: [PATCH v3 2/5] phy: qcom: qmp-pcie: Add qref and refgen regulator
 vote for QCS8300 and SA8775p PHY
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261209-8300_8775_refgen_1208-v3-2-5ec36ece6dc6@oss.qualcomm.com>
References: <20261209-8300_8775_refgen_1208-v3-0-5ec36ece6dc6@oss.qualcomm.com>
In-Reply-To: <20261209-8300_8775_refgen_1208-v3-0-5ec36ece6dc6@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Ziyue Zhang <ziyue.zhang@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Qiang Yu <qiang.yu@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796815721; l=3951;
 i=qiang.yu@oss.qualcomm.com; s=20250513; h=from:subject:message-id;
 bh=Q/ee8sqbswNbHuTDt2l0AlUcY+T3GuhnOs26W6J1Y5U=;
 b=/S7NhpAh9kKpKaYtMUf2Uo95KtemGSuIlL2o+CZoPyz+xSoyE/V/H6QXdjk5uTZbi961D3YJR
 AVfGaJUfl0nBgkTtqDb8T9YJm8fHtZT5A/QVGkNcufXjkjtuqRUAQtm
X-Developer-Key: i=qiang.yu@oss.qualcomm.com; a=ed25519;
 pk=Rr94t+fykoieF1ngg/bXxEfr5KoQxeXPtYxM8fBQTAI=
X-Proofpoint-ORIG-GUID: xQE-ym1o_bGa0rZxU4n-ZkpxAG2jbvTH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0MiBTYWx0ZWRfXx9VyCLzoznnm
 lXPF+yEqFtum2CETnu1eZhq4D1xrAKgmqll/jEAhK40Kwa3cZxQwJDg66v9f5ANyy62Uufihhz+
 OiyoPKsaZhzW4a76UDhvcv5m/kQm/1CEOkjx54rPALdAK+7atzr5ZGWCg1DiEZMObS38SXTC418
 IYGoRtjASnVw0pwqVPY2DNb9lLNaHfk7+HZDkZg8xzm5pDuNNt9tf91XFLBSLtYXUPcQd5ji6O8
 z6vmEmUAGYFjZ8dqxa79ND1KYa2zjqsRmxL8jwViGWRqvUIIscQCUTQPILcxnvavzrQYiToc9Sw
 JQjnURYbASMUoxWG0rNkHwUG7bGzafpYES+KdVW+FKBvbUWJSKYewNrWd3IfpmwHY8BBV/TDK+Z
 /mptlBpxXbfJRid7a6a37x93WMlhb4LA/f2fVzT5GyDRvQ6WbTPdBkAV1B46lSxPoDvCh7Gg990
 QrPEMkldiZoYYottFPA==
X-Authority-Analysis: v=2.4 cv=QYTzLcbv c=1 sm=1 tr=0 ts=6b193b6f cx=c_pps
 a=4ztaESFFfuz8Af0l9swBwA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=YIk--k_AxM7rg4eFQkcA:9 a=QEXdDO2ut3YA:10
 a=TPnrazJqx2CeVZ-ItzZ-:22
X-Proofpoint-GUID: xQE-ym1o_bGa0rZxU4n-ZkpxAG2jbvTH
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0MiBTYWx0ZWRfX5PfhQJVviW6B
 WUwR64UadYLpo5ciE0QTPA/pjy7BLJ88/+thnrXGuXkivb3FPoEtwmp0/mP48xIYeBrCLkyNmQy
 WRb8run+vgZefToHTQJlnNSNGW78NQw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 impostorscore=0 spamscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090042
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_112852_840848_B24DADE6 
X-CRM114-Status: GOOD (  15.95  )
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ziyue Zhang <ziyue.zhang@oss.qualcomm.com>

Add the vdda-refgen0p9, vdda-refgen1p2 and refgen supplies to
sm8550_qmp_phy_vreg_l, and use this list for the QCS8300 and SA8775p
PCIe PHY configurations. SM8550 and SM8650 share the same list but do
not describe the new supplies in DT, where they resolve to dummy
regulators and keep working as before.

These supplies were missing from the original driver, which was found
to be the root cause of occasional system crashes observed on QCS8300
and SA8775p platforms. Without voting for these supplies, the PCIe PHY
lacks stable reference clock and voltage, so the PHY never becomes
ready and initialization times out:

  [    7.303119] qcom-qmp-pcie-phy 1c04000.phy: phy initialization timed-out
  [    7.309948] phy phy-1c04000.phy.0: phy poweron failed --> -110

Note that due to a hardware issue, QREF actually depends on refgen3
rather than refgen2 as documented; refgen3 is therefore voted manually
via the refgen supply as a workaround.

Fixes: a05b6d5135ec ("phy: qcom-qmp-pcie: add support for sa8775p")
Fixes: ebf198f17b5a ("phy: qcom-qmp-pcie: add dual lane PHY support for QCS8300")
Signed-off-by: Ziyue Zhang <ziyue.zhang@oss.qualcomm.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: Qiang Yu <qiang.yu@oss.qualcomm.com>
---
This patch depends on
[PATCH v3 3/6] phy: qcom: qmp-pcie: Add endpoint PHY configuration for QCS8300
https://lore.kernel.org/all/20261114-monaco_ep-v3-3-7fe227cdfac0@oss.qualcomm.com/
---
 drivers/phy/qualcomm/phy-qcom-qmp-pcie.c | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-pcie.c b/drivers/phy/qualcomm/phy-qcom-qmp-pcie.c
index b712164982c1..110ae782b249 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-pcie.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-pcie.c
@@ -4155,7 +4155,7 @@ static const char * const ipq9650_qmp_phy_vreg_l[] = {
 };
 
 static const char * const sm8550_qmp_phy_vreg_l[] = {
-	"vdda-phy", "vdda-pll", "vdda-qref",
+	"vdda-phy", "vdda-pll", "vdda-qref", "vdda-refgen0p9", "vdda-refgen1p2", "refgen",
 };
 
 /* list of resets */
@@ -4658,8 +4658,8 @@ static const struct qmp_phy_cfg qcs8300_qmp_gen4x2_pciephy_cfg = {
 
 	.reset_list		= sdm845_pciephy_reset_l,
 	.num_resets		= ARRAY_SIZE(sdm845_pciephy_reset_l),
-	.vreg_list		= qmp_phy_vreg_l,
-	.num_vregs		= ARRAY_SIZE(qmp_phy_vreg_l),
+	.vreg_list		= sm8550_qmp_phy_vreg_l,
+	.num_vregs		= ARRAY_SIZE(sm8550_qmp_phy_vreg_l),
 	.regs			= pciephy_v5_regs_layout,
 
 	.pwrdn_ctrl		= SW_PWRDN | REFCLK_DRV_DSBL,
@@ -4699,8 +4699,8 @@ static const struct qmp_phy_cfg qcs8300_qmp_gen4x4_pciephy_cfg = {
 
 	.reset_list		= sdm845_pciephy_reset_l,
 	.num_resets		= ARRAY_SIZE(sdm845_pciephy_reset_l),
-	.vreg_list		= qmp_phy_vreg_l,
-	.num_vregs		= ARRAY_SIZE(qmp_phy_vreg_l),
+	.vreg_list		= sm8550_qmp_phy_vreg_l,
+	.num_vregs		= ARRAY_SIZE(sm8550_qmp_phy_vreg_l),
 	.regs			= pciephy_v5_regs_layout,
 
 	.pwrdn_ctrl		= SW_PWRDN | REFCLK_DRV_DSBL,
@@ -5464,8 +5464,8 @@ static const struct qmp_phy_cfg sa8775p_qmp_gen4x2_pciephy_cfg = {
 
 	.reset_list		= sdm845_pciephy_reset_l,
 	.num_resets		= ARRAY_SIZE(sdm845_pciephy_reset_l),
-	.vreg_list		= qmp_phy_vreg_l,
-	.num_vregs		= ARRAY_SIZE(qmp_phy_vreg_l),
+	.vreg_list		= sm8550_qmp_phy_vreg_l,
+	.num_vregs		= ARRAY_SIZE(sm8550_qmp_phy_vreg_l),
 	.regs			= pciephy_v5_regs_layout,
 
 	.pwrdn_ctrl		= SW_PWRDN | REFCLK_DRV_DSBL,
@@ -5505,8 +5505,8 @@ static const struct qmp_phy_cfg sa8775p_qmp_gen4x4_pciephy_cfg = {
 
 	.reset_list		= sdm845_pciephy_reset_l,
 	.num_resets		= ARRAY_SIZE(sdm845_pciephy_reset_l),
-	.vreg_list		= qmp_phy_vreg_l,
-	.num_vregs		= ARRAY_SIZE(qmp_phy_vreg_l),
+	.vreg_list		= sm8550_qmp_phy_vreg_l,
+	.num_vregs		= ARRAY_SIZE(sm8550_qmp_phy_vreg_l),
 	.regs			= pciephy_v5_regs_layout,
 
 	.pwrdn_ctrl		= SW_PWRDN | REFCLK_DRV_DSBL,

-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy

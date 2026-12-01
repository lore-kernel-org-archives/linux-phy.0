Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BF1A606A329
	for <linux-phy@archiver.kernel.org>; Tue,  1 Dec 2026 10:31:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OUBEMT42;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mo7rAgqx;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MTHKngEI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2+DWzmVVeUo83PcJuBnxgpWWQgPHzorskglt7eLSrtY=; b=OUBEMT42fdLEwPTusBRzPceX82
	WGbPFyb+f0clzWqsYN+JIsi4/Nb0j95Pa7Yi1thx2CBwcsSClaI6ynNjWHDCSUnZzUFcqEobwCh7y
	c/RnNIJKlHVn0KQu7rPgWU7yrIOpSiMURq1OpawQeZbCgZ+6DWE0vL3lL3x3vNQ1LQB3GwHLjj/Ga
	t5EUlDKhIEubC9fv+m9KzfdmLdvZfnuTeCIcjF64RkQyErK1ZrmzZHtpTKdI4e1DzG0lSlhk+Vy9v
	aKrU16wiurTF7H3BnR6dQKiyg6Ch4LQy4gn/kUaACuc73Bd5DBR08CJei40XCLt2kb9aUH0DwQEum
	MC4C3cJA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYL8o-00000007P9G-1G0B;
	Tue, 01 Dec 2026 10:31:18 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYL8k-00000007P66-28Ow
	for linux-phy@lists.infradead.org;
	Tue, 01 Dec 2026 10:31:16 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQGvi827437
	for <linux-phy@lists.infradead.org>; Tue, 1 Dec 2026 10:31:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=uG3BR9PcI21xtNvvjsVpxjzZ
	uEW1zulvt6MFd3DFKac=; b=mo7rAgqxbVmJtvG1sgEAjbyH5sslDNiseNPP5/sx
	Rs/B8dPXxxGlvk9GIKy4lZPzgr6/mrJdSDyQZVq1QLNhMiOJqsqZC1nm2y2O9O8i
	WQFUdNrbtlqKm+gEPhc+vbE6zqrHGltnbtrBM+/AqgfDlnTNxSRu0B5hnl4NTb6o
	cqsQLJxXBNLbB+VGV+tc8gelC5v8++m0u85RdyxwC3rfgWZKbNsSjLfa4ShGTiq/
	gmTWSC54+NlP8MkoY7SPJ4ayPDETK3hAXu2grf5TO6btDRVJxY998UlXNReFS+v+
	BhM0K18jweFD8G0jTEwoCroptsZhVYyUqnlt4WNEP7e9jQ==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9pts1j3t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Tue, 01 Dec 2026 10:31:13 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b5bbce6a34so721567c88.1
        for <linux-phy@lists.infradead.org>; Tue, 01 Dec 2026 02:31:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796121073; x=1796725873; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uG3BR9PcI21xtNvvjsVpxjzZuEW1zulvt6MFd3DFKac=;
        b=MTHKngEI8BXttAH4+hj+vmE2STfGb6k0EgxMqtrIzLIMzMVLfp0S6VIrxfehy9K9dD
         a7uH6Q4OODy+J8ONvhBcwxl5RKg/nyPr6XoySJPbkWbF7ZpTdZm1o94icTYBOtuLnazK
         XJPIWn/nrm2y1evHjG1vbCViuTKCcfGEZcW5jW8uQCm4WnxMclo7DJdRWZ7NBNE/Kvbv
         5YF75MZY6QRiWbk2ufmsjWxKAy2WY+9Y0hswdkhUPyUSudLzNgsvHIhqpd5NFqcKjopR
         HVJdMc61w16i4dJjRG163iE1CandH5chCpS/LrDSjhr9I2J1gNnD1hY2RZuUGnSzsn/c
         qiFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796121073; x=1796725873;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uG3BR9PcI21xtNvvjsVpxjzZuEW1zulvt6MFd3DFKac=;
        b=xX1fa2yfomCj8paGDP94LC/SRu0mcSmY9c1byp003pHMa3c6sxQ7lD+rsnJZwM31fr
         Tt/DrD+XSfv3Igra42D8J6R8WGQmb1lfmGfw8pPuWPLKKx9G92fK5c/g/uVmJEA1Ue+D
         KMzhTPk+SwQkXM82Gr5F4khw07mH5doTFbiBVspOO5E8Gy+YLOsGH0m6x/qDMGdB0Iu5
         nAt4sJaYj7DKh5RDu74khtRBZUchpsD85/XPwtrffeSmIBQDdaOEAi2FD/bvGJ1buFBc
         1N2KukMRXCnVd4luJDb8GsCFLffwR4N7y5yfK7FTZ+bqi+cq3ub0IHnjijHHNomFbZLG
         s25w==
X-Forwarded-Encrypted: i=1; AL+hErEbr77OtUi9oJAy7nZBvxkm8rlFNy3ClFdn2Cdf1HT//vCAB3zIGgZKU8dOfYGw93D1iBkRA3YrHY0=@lists.infradead.org
X-Gm-Message-State: APuU4Z8HCRvc0Y8fqAIzajSpEJVfv00tFIgSBDnDcqOfwk5OTp0Wci4y
	mW22spMLGODcPZgHh1Vl48I81RhytoMpdeRkkCkL6UrJrwZaktm9IzmfFA36fpR/0BCQUr0TzwJ
	Dx20oFJ0LhkD+BWFrFG/PbTOojkKHn512lX3Zk3V4EduM93o49y9c6Dg4zWSet6z4Ts4Z
X-Gm-Gg: AZFdTZdVgPznbPyg+usZQPBtS5VjOGtIQPWqtVoU+fhZgMXT/k1Nrt3Edwqc0WUvpO0
	vrPjtl6ImPmwrk7rlOjyU8wNiSZdEdi7qMuYjGR5dKrdz1QnH8xwX0Arzd1VDSZNvT5k6EOK66v
	+vJ1E+PpX3j/9t75mvnk0tvF6ecWmgHZ8iHuwrkIbMaPIl5nKcvojh0cS5YGEuIojXvzemNLrlZ
	ZspKmu77cV3AmXgvJBB4P1FF3hduhlOLOOjTs7yRBQhyj+HnYH24Suq3LlmVOkwq1S+jN0DlB9w
	os5/LQP/dhEJ+4y2KJ4KIy/V+ho+g4GDVRi/jr0VAqOFl+zvvnqf9X599Nmp8uyf/DofLhK6A1t
	iyoNVfysSBmaK17pUW4G2EmaLKkdbuZMO5RruDtqCLjhJXRsUm6n8JYIJ3Q3/5wqgE5wA8wLzGI
	ir4HDvjz+g4/xgJuKT5A==
X-Received: by 2002:a05:7022:23aa:b0:1b5:23e7:3387 with SMTP id a92af1059eb24-1b55688dd29mr49128584c88.19.1796121073185;
        Tue, 01 Dec 2026 02:31:13 -0800 (PST)
X-Received: by 2002:a05:7022:23aa:b0:1b5:23e7:3387 with SMTP id a92af1059eb24-1b55688dd29mr49128554c88.19.1796121072647;
        Tue, 01 Dec 2026 02:31:12 -0800 (PST)
Received: from hu-qianyu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5567e2bd1sm81908757c88.3.2026.12.01.02.31.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 02:31:12 -0800 (PST)
Date: Tue, 1 Dec 2026 02:31:09 -0800
From: Qiang Yu <qiang.yu@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Ziyue Zhang <ziyue.zhang@oss.qualcomm.com>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        peter.chen@oss.qualcomm.com, linux-arm-msm@vger.kernel.org,
        linux-phy@lists.infradead.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/4] phy: qcom: qmp-pcie: Add qref and refgen
 regulator vote for QCS8300 and SA8775p PHY
Message-ID: <aw6h7eCt4jFsRCI2@hu-qianyu-lv.qualcomm.com>
References: <20260916102023.2054761-1-ziyue.zhang@oss.qualcomm.com>
 <20260916102023.2054761-3-ziyue.zhang@oss.qualcomm.com>
 <ded7f87c-74d5-423f-acd9-efa83a472c2b@oss.qualcomm.com>
 <avv8Nx/ikeIML9DE@hu-qianyu-lv.qualcomm.com>
 <138f4a0e-b5ff-4f19-bff1-9d33c57a734f@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <138f4a0e-b5ff-4f19-bff1-9d33c57a734f@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA0MSBTYWx0ZWRfXy00MFrPWMFR+
 b1tCU/txIrYtgpkodlxEMvjZLE9yFixKvXkCj0GtieHKZrtW51a2GDfXIZiTYXxe7qJ2KHE16IT
 TyiXChT9JZt6ANwjhwI0iPhSnIw3r7ynfnZmQw346Qg1aKcbVcTgwBZBaWhrskumcVqxSorBssd
 0fzrGRO8XX4WWW4IYJ7TTXkCc2E5YCAThTgy9vnz9YR36BMH91Ox8SSt1rBxZuh4a87BFBdgHDC
 eLRTlE40uG28l2MoXP/U0wwUoUO0e27+fqgIj41PQO2fKQE8U9WRrResb3JQzZXA/vsOpMgGJO9
 z++1bORwV4wHk2wxVPY6xLBlanGC6v0kb5cCOlnZIdfMStyS+pA+sbY9OvPFyn8sJDIkjvBw7rr
 5hRY42A7QhddB6JkOfyZowUMFa6mtbbIkKj8o4zq7hidqvNNWJOOUaB+ygo1TCIZvcRCkbZWDVi
 JrCGVcIEFhOi0s9J2Kg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA0MSBTYWx0ZWRfXz/MPXZ1DXKAd
 Sdo5NXMr/aqhpFoHnK7ZbOKrkzeSeoMQ9v9GpY6ciJ1hxDn/kxM7tL36nNTigIAJgtY8lJ3V8vw
 P5zcEEpZnuo27oSdj0c+p7/6nuWpEbQ=
X-Authority-Analysis: v=2.4 cv=Cqoq4X4D c=1 sm=1 tr=0 ts=6b0ea1f1 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=h7EO1WJoEG8BfHLh9ukA:9 a=CjuIK1q_8ugA:10
 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-ORIG-GUID: f5od5rzs4oyaqSbItIh670q1qvK4B0be
X-Proofpoint-GUID: f5od5rzs4oyaqSbItIh670q1qvK4B0be
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 spamscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010041
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_023114_613063_C6701BDB 
X-CRM114-Status: GOOD (  28.56  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 11:16:36AM +0100, Konrad Dybcio wrote:
> On 11/17/26 8:03 AM, Qiang Yu wrote:
> > On Wed, Oct 28, 2026 at 03:37:40PM +0100, Konrad Dybcio wrote:
> >> On 9/16/26 12:20 PM, Ziyue Zhang wrote:
> >>> Add a new sa8775p_qmp_phy_vreg_l that includes vdda-phy, vdda-pll,
> >>> vdda-qref, vdda-refgen and refgen supplies, and use it for QCS8300
> >>> and SA8775p PCIe PHY configurations. This avoids modifying
> >>> sm8550_qmp_phy_vreg_l and breaking SM8550 and SM8650.
> >>>
> >>> These supplies were missing from the original driver, which was found
> >>> to be the root cause of occasional system crashes observed on QCS8300
> >>> and SA8775p platforms. Without voting for these supplies, the PCIe PHY
> >>> lacks stable reference clock and voltage, so the PHY never becomes
> >>> ready and initialization times out:
> >>>
> >>>   [    7.303119] qcom-qmp-pcie-phy 1c04000.phy: phy initialization timed-out
> >>>   [    7.309948] phy phy-1c04000.phy.0: phy poweron failed --> -110
> >>>
> >>> Note that due to a hardware issue, QREF actually depends on refgen3
> >>> rather than refgen2 as documented; refgen3 is therefore voted manually
> >>> via the refgen supply as a workaround.
> >>>
> >>> Fixes: a05b6d5135ec ("phy: qcom-qmp-pcie: add support for sa8775p")
> >>> Fixes: ebf198f17b5a ("phy: qcom-qmp-pcie: add dual lane PHY support for QCS8300")
> >>> Signed-off-by: Ziyue Zhang <ziyue.zhang@oss.qualcomm.com>
> >>> ---
> >>>  drivers/phy/qualcomm/phy-qcom-qmp-pcie.c | 16 ++++++++++------
> >>>  1 file changed, 10 insertions(+), 6 deletions(-)
> >>>
> >>> diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-pcie.c b/drivers/phy/qualcomm/phy-qcom-qmp-pcie.c
> >>> index da83358c97ea..ab81c6e584a8 100644
> >>> --- a/drivers/phy/qualcomm/phy-qcom-qmp-pcie.c
> >>> +++ b/drivers/phy/qualcomm/phy-qcom-qmp-pcie.c
> >>> @@ -4094,6 +4094,10 @@ static const char * const sm8550_qmp_phy_vreg_l[] = {
> >>>  	"vdda-phy", "vdda-pll", "vdda-qref",
> >>>  };
> >>>  
> >>> +static const char * const sa8775p_qmp_phy_vreg_l[] = {
> >>> +	"vdda-phy", "vdda-pll", "vdda-qref", "vdda-refgen", "refgen",
> >>> +};
> >>
> >> I think we could grab them unconditionally, as QREF/REFGEN appears
> >> on most/all SoCs (perhaps with regulator_optional_get so that we
> >> defer the correctness of this to dt-bindings for any specific
> >> platform)
> >>
> > Do you want to add "vdda-refgen0p9", "vdda-refgen1p2", "refgen" in
> > sm8550_qmp_phy_vreg_l?
> > 
> > What about this patch that adds "vdda-refgen0p9", "vdda-refgen1p2" for
> > glymur, https://lore.kernel.org/all/20261104-phyrefgen_1104-v4-2-ba508fc6ab40@oss.qualcomm.com/
> > Do I need to remove glymur_qmp_phy_vreg_l and add "vdda-refgen0p9",
> > "vdda-refgen1p2" in sm8550_qmp_phy_vreg_l?
> 
> I think we can ultimately just have a single list. How that is
> resolved depends on which patch gets pulled in first.
>
Okay, thanks for your response. Will respin this series.

- Qiang Yu

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy

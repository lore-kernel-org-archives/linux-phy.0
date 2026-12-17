Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6A79606A31D
	for <linux-phy@archiver.kernel.org>; Thu, 17 Dec 2026 13:51:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=y+evunCB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MFxLOtSc;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T4cYn2cE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=N57M8C5H89NmFt8Al6bRdFG3K1KD+0Tqf+g+RQ7CWnk=; b=y+evunCBCLrDGoQIQPMBq24mBA
	olUOU+8dtIoknFGuYs/1VtRZsRqigDBvFCGiYoNz9qcWUZEILE8bt2drWtowYatbLDdXOB9o+5whN
	BidbUmAcEPqDg2hLwUfuoSA1QVzIXczm2t6H1j49IEEBaY6BkuZfYEe0fdOrGj+KGX59MWK5/moZQ
	Ubd3LDHe4IdakpWyeQi6B8/PK6uHvGqFqKTcEasoHTPIICQK2Bo0hK/12t1k4q2RDbmy9nZebcg6u
	wsQKeS/QekXQqCMfLc2BdW9anoTc1lsa7MDlUI2VbBcODAJ2KdVw8ukkrFE6ozv2toajXfTnm8OV+
	dxDwJDxg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeBsq-0000000GwFh-22MN;
	Thu, 17 Dec 2026 13:51:00 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeBsn-0000000GwFL-3XRv
	for linux-phy@lists.infradead.org;
	Thu, 17 Dec 2026 13:50:59 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQWXf1937717
	for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 13:50:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RYTsWvpeOYlX4QJR1RskmL8gWyFjVtUlihyXtoAMPWo=; b=MFxLOtScgFEQnkbU
	O+9phl2M5sEYQ3NJpbG1u3tf2gSYeiGxpStwDNRJZwv2qV6VaEPieMAAGytBOl4i
	VYhZHVE5dJQB2LDHOq30BDwzDF+0PKk9Fwx+3TSe8hrlxZsCaYX+7/7gMh4PyQTa
	MY0MHLFgdcChlWCWT27v/e+Y83vX0sTCnQ6Z9vVz8Iv0JePlQvq1bWJDr/5A/zQP
	koaFAaXUng3RSsx5m7kp8+nI3WinTABVYf++8Kj7niVdm68CCwNCZf2vUGWe2VQI
	JKT1yivJjly8R2Qhr9nixL675oIFd1Zj1Yf9zTVqt1JIFLz6EQTr4qKXtSdef3v4
	672q9g==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm9nxsv2y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 13:50:56 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cdaf2073b0cso544701a12.0
        for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 05:50:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797515455; x=1798120255; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RYTsWvpeOYlX4QJR1RskmL8gWyFjVtUlihyXtoAMPWo=;
        b=T4cYn2cE5/yg5+v0eAStAUfnMX5sWk+xevMP6Eu/9d4Gp/fY7x9yiDOkOM8iOU9O1B
         i65VOVCZrjsW5Gt+UXiJTN6pXREMj5th/YJuoxe80lRj/EUD08GxT2n4mbAkhacW2PPJ
         euJMX8JnJAAnXuZgaHdW97x0fm55N8927LlNyUQx23GZPXstDnFLHqn2MIk1owNRDK+V
         XQU6V6uzRioR+7auA954+tt+QiIfDqjr5McrgEfH162zThPTln3Wa8F0+1Q6GmudiDMf
         OJe3sBqKZ3AEFFCPb1sN1vyvKB6TYEfA9WGhb2QFcqN1zWkixVQUVMdsfKy1Cyd22o5o
         f9Lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797515455; x=1798120255;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RYTsWvpeOYlX4QJR1RskmL8gWyFjVtUlihyXtoAMPWo=;
        b=q8aZ9o6YUoRcruqbDHGFPgqKwT9PCHIPzyr/6g2+55FQiLP4Mz5LSCW4AfqPH295tt
         r2LDQx58CXLEH4A5Ij/m5ooBXCNMiSLRpzsVt9TJmBousaTb51uNWnJpstRbiBnJZ9D1
         AYfoOb2BKpcUMzD6rTmeNFnS0yVyHFj8LDwrv2R8W3XhyISKz6KZM/9FDw3s/qS1YxQa
         DU/Ir5RwszFU0XsL6knzHp2wvZNEb2geIEtSWNb17PSDAeTfD73ROFih39qgH7T7pQex
         bAh3wBQH3IJL8Dj8g+YEr7qW914oCU0LSYSjioTgqnOYUKtHuEcpykyjqlwHIGLy+7vQ
         huvw==
X-Gm-Message-State: AB4q+uEDfq64HMuhi/TO/7161FCTJvXWoOkol9ARh87XzImrAdN4lxLC
	wiDKiD0sGTwjLF04/HpYS9DRh+m/a8hVc2K0IDWlkkL7X1xcGRvBcAEIuV5i9wly/lrvsCDgpPt
	42DSJLGNHvzJknHvlr5NmpNgtXQAHptkM6SipqlQ/F2oLBHrKhArG6oSDd/al9LTN6jaENQVerK
	Fl
X-Gm-Gg: AZFdTZfTzmx0zzKoeBShneIrLZzAktH3OEelgsFCGidkyRmBpMFFnUml6R1OO9nJ9ar
	kXgGVhes2cMe5VOLe3WtUkQ78p5bSVBMSA8NB9YD+DLkkH4HrkT9xNovEq/c8nLFOXx22U3rOYX
	TGj3rCWVA9fdg2HLWxe6RnLqO+QXKK7x6yqAFBm2HBUj+rc0PgOxue1r86RDIImS/1tSQL0mlEJ
	R1DlfV32k2Tqr1hLLKUs+1yqllxBQ5bewNgn5S8jJiAlm3BS44ru3HH2+qTpqxuStqq5ElAKpnZ
	8ldTl9Hj4l1wRhCnvCj7vStZPtYQeV7wj364zUee0zIsnGAE4aeL/WkMf7NsVOPJ41gHMdORvoH
	OBnwVpZSwsqNWNiQfcw3TupG8CtUr8BV7ML0m2UO4TsFMB23qofclYv/ohQe+KmzJixcqyL6bh0
	vM+d2hfkcWl6yf
X-Received: by 2002:a17:902:cf05:b0:2f4:984d:5746 with SMTP id d9443c01a7336-2f5488e278amr17735255ad.8.1797515455456;
        Thu, 17 Dec 2026 05:50:55 -0800 (PST)
X-Received: by 2002:a17:902:cf05:b0:2f4:984d:5746 with SMTP id d9443c01a7336-2f5488e278amr17735065ad.8.1797515454808;
        Thu, 17 Dec 2026 05:50:54 -0800 (PST)
Received: from [10.204.78.119] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e488csm75843995ad.4.2026.12.17.05.50.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 05:50:54 -0800 (PST)
Message-ID: <0e7b366c-520a-4e1c-a224-fb78e0532e49@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 19:20:51 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v9 03/10] phy: qualcomm: qmp-combo: Update link rate
 specific DP PHY tables
To: sashiko-reviews@lists.linux.dev
Cc: linux-phy@lists.infradead.org, vkoul@kernel.org, neil.armstrong@linaro.org,
        olteanv@gmail.com
References: <20261217-glymur-phy-v3-v9-0-d3562462dfc1@oss.qualcomm.com>
 <20261217-glymur-phy-v3-v9-3-d3562462dfc1@oss.qualcomm.com>
 <sashiko-outbox-275306@kernel.org>
Content-Language: en-GB
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-275306@kernel.org>
X-Authority-Analysis: v=2.4 cv=fO2sTpae c=1 sm=1 tr=0 ts=6b23e8c0 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=ratobU29RyefLV1K7voA:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-ORIG-GUID: 96E1LDS5lY4DsRg_8wnJv7dayYJOyiE5
X-Proofpoint-GUID: 96E1LDS5lY4DsRg_8wnJv7dayYJOyiE5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NSBTYWx0ZWRfX+aVjQNTNlDkf
 7BAeQ1+RCfezmiQAnk8B0EIGqkOybamr5HlyhBLZ1HAJtVstcYiihRbXR483A3AGbixsPvko0Dn
 NC5eEBSyubAXAiEf63wJvxA2P3vWMLNq9JBhn+9FdDFI9gk8FrIplhKr1FR2nAEXSrZJO4OjFTn
 yWd2V5e6DqaJT+vg5FfCFTJnSo/rjUBjE18PCqvxNt4vIKVDlLQkKumn8Ia/w2qPqNHkdETlQ9U
 0+acdBCphadl2qiW80fH05iJpMHfaxLFcJfw3YP+4Os4WdP0hmAQDnP+6tykkpbTq7MFJlwEgB7
 o0BOkdIqaEyPTJSyBW+dZfSJ+fb1kHXJWjn9DA8uZ+z5QGZjXnKNSAH90hRHrbYf2t3tUkxHE2f
 WCGP7Nbqk596qEhz6XviAAN+YFq/zd3zvPifdrcKxCE6vUzKm7pFcpj066QEidj3R+8OfXo14aJ
 ALB+JLuhQcGUNcb7PeQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NSBTYWx0ZWRfX/0gxHi1fTPQx
 syIODkVkZmVbnjOIVZrfGOPZE+F4akrt0qyJ0kQCy1G44gByqfEUgDEAZD8A9/izXegUdAcAbnJ
 pF9tbf02TIEdyiRjz6QQKXuFjokg/w4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 phishscore=0 bulkscore=0 malwarescore=0 spamscore=0 adultscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170055
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_055058_016148_83C2F043 
X-CRM114-Status: GOOD (  16.52  )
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
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/17/2026 6:41 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] phy: qcom-qmp-combo: duplicate common register writes in v8 DP
>    rate tables
> --
>
> commit c3cc58d9ef3dc97d3f3c48044db6cb6ee8694326
> Author: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
>
> phy: qualcomm: qmp-combo: Update link rate specific DP PHY tables
>
> This commit updates the v8 DisplayPort PHY link-rate serdes tables
> (RBR, HBR, HBR2, and HBR3) with revised VCO calibration, lock compare,
> SSC step size, clock forward, and bias enable register values.
>
>> diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
>> index e531d3dbf3a6a..a51e5d6fe832c 100644
>> --- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
>> +++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
>> @@ -1756,11 +1756,12 @@ static const struct qmp_phy_init_tbl qmp_v6_n4_dp_serdes_tbl_hbr3[] = {
>>   
>>   static const struct qmp_phy_init_tbl qmp_v8_dp_serdes_tbl_rbr[] = {
>>   	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_HSCLK_SEL_1, 0x05),
>> -	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_BIN_VCOCAL_CMP_CODE1_MODE0, 0x7a),
>> -	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_BIN_VCOCAL_CMP_CODE2_MODE0, 0x02),
>> +	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_BIN_VCOCAL_CMP_CODE1_MODE0, 0x8d),
>> +	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_BIN_VCOCAL_CMP_CODE2_MODE0, 0x27),
>>   	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_SSC_STEP_SIZE1_MODE0, 0x83),
>> -	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_LOCK_CMP1_MODE0, 0x37),
>> -	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_LOCK_CMP2_MODE0, 0x04),
>> +	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_SSC_STEP_SIZE2_MODE0, 0x02),
>> +	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_LOCK_CMP1_MODE0, 0x1c),
>> +	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_LOCK_CMP2_MODE0, 0x02),
>>   	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_DEC_START_MODE0, 0x54),
>>   	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_DIV_FRAC_START2_MODE0, 0x00),
>>   	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_DIV_FRAC_START3_MODE0, 0x06),
>> @@ -1768,16 +1769,17 @@ static const struct qmp_phy_init_tbl qmp_v8_dp_serdes_tbl_rbr[] = {
>>   	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_VCO_TUNE2_MODE0, 0x00),
>>   	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_BIN_VCOCAL_HSCLK_SEL_1, 0x05),
>>   	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_CMN_MODE_CONTD3, 0x07),
>> -	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_CLK_FWD_CONFIG_1, 0x30),
>> -	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_IP_CTRL_AND_DP_SEL, 0xa4),
>> +	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_CLK_FWD_CONFIG_1, 0x3f),
>> +	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_IP_CTRL_AND_DP_SEL, 0xa7),
>>   };
> [ ... ]
>
>> @@ -1842,19 +1845,19 @@ static const struct qmp_phy_init_tbl qmp_v8_dp_serdes_tbl_hbr3[] = {
>>   	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_SYS_CLK_CTRL, 0x02),
>>   	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_SYSCLK_BUF_ENABLE, 0x06),
>>   	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_PLL_IVCO, 0x07),
>> -	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_SYSCLK_EN_SEL, 0x04),
>> +	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_SYSCLK_EN_SEL, 0x3b),
>>   	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_VCO_TUNE_CTRL, 0x00),
>>   	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_VCO_TUNE_MAP, 0x00),
>>   	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_CLK_SELECT, 0x30),
>>   	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_CORE_CLK_EN, 0x00),
>>   	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_CMN_CONFIG_1, 0x16),
>>   	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_SVS_MODE_CLK_SEL, 0x15),
>> -	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_CLK_FWD_CONFIG_1, 0x30),
>> -	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_BIAS_EN_CLKBUFLR_EN, 0x10),
>> +	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_CLK_FWD_CONFIG_1, 0x3f),
>> +	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_BIAS_EN_CLKBUFLR_EN, 0x17),
>>   	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_CMN_MODE_CONTD3, 0x05),
>>   	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_CMN_MODE_CONTD1, 0x24),
>>   	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_BIN_VCOCAL_HSCLK_SEL_1, 0x02),
>> -	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_IP_CTRL_AND_DP_SEL, 0x84),
>> +	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_IP_CTRL_AND_DP_SEL, 0x87),
>>   };
> [Severity: Low]
> Can the register writes that are now identical across all four link rates
> be kept only in qmp_v8_dp_serdes_tbl?

These values are taken directly from the hardware programming sequence, 
and we prefer to keep each rate table self-contained

for clarity and easier auditing against the PHY spec. The redundant 
writes are harmless here.

Thanks,

Nabige Aala

>
> qmp_combo_dp_serdes_init() always programs qmp_v8_dp_serdes_tbl right
> before the selected rate table, and glymur_usb3dpphy_cfg is the only user.
> Keeping the same constant in every rate table adds redundant writes and
> makes future updates more likely to diverge across rates:
>
> - QSERDES_V8_USB43_COM_SSC_STEP_SIZE2_MODE0 is already set to 0x02 in
>    qmp_v8_dp_serdes_tbl (by commit "phy: qualcomm: qmp-combo: Update DP PHY
>    common init tables"), so the 0x02 entries added here to the RBR, HBR,
>    and HBR2 tables (and the existing one in HBR3) duplicate it.
> - QSERDES_V8_USB43_COM_SYSCLK_EN_SEL is now 0x3b in
>    qmp_v8_dp_serdes_tbl_hbr3, duplicating qmp_v8_dp_serdes_tbl.
> - QSERDES_V8_USB43_COM_CLK_FWD_CONFIG_1 is now 0x3f in all four rate
>    tables and can be moved once into qmp_v8_dp_serdes_tbl.
>

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy

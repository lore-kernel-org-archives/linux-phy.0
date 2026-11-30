Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4E24606A33D
	for <linux-phy@archiver.kernel.org>; Mon, 30 Nov 2026 11:01:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZJToVN6b;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=k2MKXolz;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e63OGvF1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hM7kH1MI07/iLlPV3oyQ8Mnbl91jalA2t+Ti1LX/OxE=; b=ZJToVN6bsZ2YE7ouBSYUGhPmVG
	dvS33QULAniqU4LoLlL5QGHr+VlTA9h9Zc8YtaHZFNZdJQZcMw1mI4WAy9L10qwcZCY0Qst9hN+A9
	zuVzdbmrw2fkCTr0gEB1YUyvsamzCwdCxImmB/pQH1c/E+HqIMdgOCxbpE1F4hkTrHy/SiZjrRxDj
	kop9IVlfoIh/GNhtgABFE6DLzS4v8E+K11mAhlp3XErtVHTe5WamzVkZxfgffoS47+FRB5/bDw80W
	9gotPzMblSRWvbwmdEMPTR3iFsVrKRCmwuUsscl4QG3yawzr6lyyKca+/m78z95jb36c/Vs4TWxBd
	zEL0xFmw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXz85-00000004FmI-2mWt;
	Mon, 30 Nov 2026 11:01:05 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXz83-00000004Fk4-0UOT
	for linux-phy@lists.infradead.org;
	Mon, 30 Nov 2026 11:01:04 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V3Gl2004166
	for <linux-phy@lists.infradead.org>; Mon, 30 Nov 2026 11:01:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1uRIJNWtxP5KLEVLzwh1iCi1r0+MOKlC4ZfYmiQTOKk=; b=k2MKXolzck+hAVfw
	k3f88XXYSyPSmNK84P1Bom74vPEzWo1T0Y3w8PH+z2AQH4mUJNs8+BUXj+DMnzEm
	1QL8PDN51JlI7i4wfML5mZZBykTebJZSxWIgvNzf+rhE32gnvNOIxQxSDGkH1fY/
	reqNu06cjjFepQ+RwtvBaBwLfpepmc/6tJDuqHn00Om0crpmUzfoeHcjCNC1WNzX
	LLl0FXbnR1e6BolhldpIxuWs0N2qsKgbLKD3XllwkmCVamM2eMKnq4UC2M+x6fLo
	MhDOaiRtxmhFdc4KOVMMPX78lKFmXaIiFc2RSwb+uqAYeGOszJg7YcSpVkwmkRZ6
	hl8GUw==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9477gyya-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Mon, 30 Nov 2026 11:01:01 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b4cd0f7abfso7859715a91.3
        for <linux-phy@lists.infradead.org>; Mon, 30 Nov 2026 03:01:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796036460; x=1796641260; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1uRIJNWtxP5KLEVLzwh1iCi1r0+MOKlC4ZfYmiQTOKk=;
        b=e63OGvF1reitddCxZPgcvkFtK6dSBBsxgQVlsmkx81orSio5e+48yyQ/WOChCi7Cni
         5+s2qXh/lEc/iazRQUx2m4OSXQ948gMvTxJ1YF9+ESShylZzQKRJkJGEXcxjTKNinDVs
         TcmkLZXfb9ZBGdoQlo9qJgkQDgcnHTv1yE0bFLL41qPX4oPSMv6y586WrtGH7NDDugag
         8jDVIhL3gppIZ1rCqaeL9ANGkmv810+RxxuCfBJWTcmA+6QrbRhllhn2PZPd+UBhy6tS
         LBa5holTsfOKKQ+/GiAycNxZss3lmkkSpQJ6Cuvu/nm8Bl6etugLzHI9kii9pIa9GK30
         IZkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796036460; x=1796641260;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1uRIJNWtxP5KLEVLzwh1iCi1r0+MOKlC4ZfYmiQTOKk=;
        b=frlPRg+VsXZeaPmVwfIgKT9MMEYpU9h8NFksm7/4KxpyH77H5T/hyJk94OEzlzyoMg
         gdqDY5Sbbw7lfv2z495h1oqBZ7G//7XARza+sAzo7K1YufLSizla2RxGp+X7y0EXLuCw
         XWUhgVe5/Kbs5JZ50sBlDQUQqqpQWgs2Hugw3DwTLWQIdEZRKvHrzrvvSnoJQ7DhNs0k
         xWHd2iNUz5iiNvvy7fNYHelRYMz1fNW5zxtyZ5Fzc69u7cnuCvORjFLilPHFpUhx6iGd
         RJAq4Jh6UF3WDp7r1ReKUlTA5uzlcLa2SfKk1no+Vw5ENL3oB3vfebweY/3lQm/qta5p
         j7xg==
X-Forwarded-Encrypted: i=1; AL+hErEjynn+TRm5xZKI/TZnMIJsdkiey1GPhrBn6W9tTg8RS1Jv8iG1nbRzUlyxymUKmli4L6zVZJ0ot7Q=@lists.infradead.org
X-Gm-Message-State: APuU4Z+WZ0HDkZirW6ZqNfwrdKac1cz4kM9R/SKmAvjRXxNw/y+aBmDA
	YfWNRJNOOELOIjKlVnz/E/8KCK/UFzlVOvGuSqEOiUt3CP46JMeECAUX+eNikMO9htpNn3Pqiha
	OEqCUcQpI2pwQpMXCbzYqhwN0mzifQytDm/WV1w5pDVho1/B+hDR5ImtJa8WmWxQCgA2U
X-Gm-Gg: AZFdTZd1rpv+bafdUKVbww/vUCrDUaYGBSP0Dcc80pni//RnC2MT36UdL5wjw3RQbYC
	ACocnSQaPAsKmInR6IPBTl3vIfBjtoSy8EPXyAAK6c1LMJC5GnjsKsMsBxSLbqeEQeoebNJoTLp
	xh+gqDjrEtLnrN319IMFokr4XSClrov7fU49jaB3cvdyO5SFksAzLmDrXRlWOa14sBBbCXV3CNM
	m2z7+ueuaubQbM9Tea/GTHFqnw+eQ6F4Mvtu1Qsw7bgQxuPuFIJnKTy4GE5Qzu4VeA/X6OEunZ/
	rbXv/ubzCSNcDaJZ1+KwwBTXGgi5TEOMUBy8kMRdZmooxhrRqWwG30T6d+UcYAsWYDbAmPweuQK
	jArkLexuqhA2BRfnvNZBSvW6/C41rbSsYaiI4FNXvVruBLZyXrEIsn8r4ZztPU+auO9qG6a4/Ow
	rogg==
X-Received: by 2002:a17:90b:4fcf:b0:3b5:728d:2d18 with SMTP id 98e67ed59e1d1-3b5728d2e6amr4725261a91.2.1796036460331;
        Mon, 30 Nov 2026 03:01:00 -0800 (PST)
X-Received: by 2002:a17:90b:4fcf:b0:3b5:728d:2d18 with SMTP id 98e67ed59e1d1-3b5728d2e6amr4725132a91.2.1796036459197;
        Mon, 30 Nov 2026 03:00:59 -0800 (PST)
Received: from [10.218.10.142] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad0b2c4sm51923149a91.4.2026.11.30.03.00.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 03:00:58 -0800 (PST)
Message-ID: <1cfd168f-325a-4d2d-b79f-3f79d14a03de@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 16:30:54 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/2] phy: qcom: qmp-combo: Add PM suspend/resume
 callbacks
To: Manivannan Sadhasivam <mani@kernel.org>
Cc: Vinod Koul <vkoul@kernel.org>, Kishon Vijay Abraham I
 <kishon@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org
References: <20261113103111.156476-1-prashanth.k@oss.qualcomm.com>
 <20261113103111.156476-3-prashanth.k@oss.qualcomm.com>
 <179578690105.13164.10122053052435645688.b4-reply@b4>
Content-Language: en-US
From: Prashanth K <prashanth.k@oss.qualcomm.com>
In-Reply-To: <179578690105.13164.10122053052435645688.b4-reply@b4>
X-Proofpoint-ORIG-GUID: z8d6qlgEROI17xBPN_WyH3W_iARMekxD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0MyBTYWx0ZWRfXxwWU4J7X2zGA
 CbrSEX2qUrn2OoQb8jLL60mfr57lGfE814XAIeNYzRCvtFYCt3XRUV0aQHzCK9uAuPpgSR+YuIh
 YmQC595wdYpoy7mOCUwBKzqrAfzwLVk=
X-Proofpoint-GUID: z8d6qlgEROI17xBPN_WyH3W_iARMekxD
X-Authority-Analysis: v=2.4 cv=CN6/zhrD c=1 sm=1 tr=0 ts=6b0d576d cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=c92rfblmAAAA:8 a=EUspDBNiAAAA:8 a=aUfI303XAKCfRJQOB4MA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0MyBTYWx0ZWRfX1jEr7l4ottNq
 Xe0PrirJYBgqo13kBsqtF46/JfH37hAgpuWC2bCtfmxffAqamN85Rc9ExZIArJWuHDmkp73Eb9L
 TQRGvzUjJM5BFB2jTQYH9ck5LIUQe+41zK1G3aSqi+uYMRDMpld1NQlCdEi7NFaYCdfhYxYhDai
 itkdNGhFrOlTQWa1SmoF1X5U7WOMFn0kgqqey+oQWM1Prew7fc9CeXaVs1Lde29PA3+aXNbQhmM
 JXRqxSW0LBIpZjvgEEeDr2ALoBgbdipbVYEcj3qoBrctbRFc4KPMDF3TZv8Pmpj80tbYaWikdaw
 ObxBbp6uC+B4QQzNozGH2rV9uE9qmLPfK5Utk6X9G+xwxexdClOtWT6goPunfUTTM4OLxFyz3Pe
 ZSa8cQ7F7UrRIcM4XlndYURCfQJpK/ZhV7pEaPlJlG4hykUqEL2cT1Q5YG/HNurprq87E5RhYnm
 MYHVhZ4NYqG0Erq3NBA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 clxscore=1015 suspectscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300043
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_030103_275197_78803546 
X-CRM114-Status: GOOD (  18.39  )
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 11/27/2026 7:11 PM, Manivannan Sadhasivam wrote:
> On 2026-11-13 16:01 +0530, Prashanth K wrote:
>> Currently when we perform system suspend, the phy clocks aren't
>> turned off leading to power leakage. Prevent this by adding PM
>> suspend/resume callbacks for the qmp-combo-phy which toggles
>> clocks on/off correspondingly.
>>
>> While at it, add mutex guard in runtime_suspend/resume in order
>> to prevent any race between RT operations and phy_init/exit(),
>> as it can lead to unclocked register access crash, underflowing
>> the clock enable counts.
>>
> 
> I don't see how this race can happen.

https://sashiko.dev/#/patchset/20261022104321.306679-1-prashanth.k@oss.qualcomm.com?part=1

This was suggested by sashiko, and later Konrad also suggested to throw
a mutex guard for safety. Its true that we havent seen any issues for
now, but it would be safter to have a mutex to avoid concurrency.

> 
>> Signed-off-by: Prashanth K <prashanth.k@oss.qualcomm.com>
>> ---
>>  drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 7 ++++++-
>>  1 file changed, 6 insertions(+), 1 deletion(-)
>>
>> diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
>> index 187f0cd11f6c..65d280f45db1 100644
>> --- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
>> +++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
>> @@ -4717,6 +4717,8 @@ static int __maybe_unused qmp_combo_runtime_suspend(struct device *dev)
>>  
>>  	dev_vdbg(dev, "Suspending QMP phy, mode:%d\n", qmp->phy_mode);
>>  
>> +	guard(mutex)(&qmp->phy_mutex);
>> +
>>  	if (!qmp->init_count) {
>>  		dev_vdbg(dev, "PHY not initialized, bailing out\n");
>>  		return 0;
>> @@ -4737,6 +4739,8 @@ static int __maybe_unused qmp_combo_runtime_resume(struct device *dev)
>>  
>>  	dev_vdbg(dev, "Resuming QMP phy, mode:%d\n", qmp->phy_mode);
>>  
>> +	guard(mutex)(&qmp->phy_mutex);
>> +
>>  	if (!qmp->init_count) {
>>  		dev_vdbg(dev, "PHY not initialized, bailing out\n");
>>  		return 0;
>> @@ -4761,6 +4765,7 @@ static int __maybe_unused qmp_combo_runtime_resume(struct device *dev)
>>  static const struct dev_pm_ops qmp_combo_pm_ops = {
>>  	SET_RUNTIME_PM_OPS(qmp_combo_runtime_suspend,
>>  			   qmp_combo_runtime_resume, NULL)
>> +	SET_SYSTEM_SLEEP_PM_OPS(pm_runtime_force_suspend, pm_runtime_force_resume)
> 
> Same comment as patch 1.
> 
> - Mani

Yea, that sounds better, will do that.

- Prashanth K


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy

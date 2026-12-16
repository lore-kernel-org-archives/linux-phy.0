Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70F02606A32F
	for <linux-phy@archiver.kernel.org>; Wed, 16 Dec 2026 06:37:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AfLgupon;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Cy1qI46k;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bVr/h9QE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vGqeximbebTQXL50Da1X+aORZiy2R3I8pPPi2ogOwak=; b=AfLguponU2J4EQZHIQUUYtBCaD
	soEHF+S6bMeeVyNbXS3Dlz8Uf2sxZis/z5Waw2c+BMSoaGRLQzqLoqYWu9Uilhzk5LdA+4vUM+e7o
	l1WqaEeGByMPvEIB/uFWTI7dKWA1xBRqeXGI77do5z8Rccg2Rjhj/oGiaXyDflGJFvdZjKl182PtJ
	K8Cq7K0E/hiSYX/73Y1ZELTLuZ3zcsYzwOflKkMveypN7DnkvzaUFWemBrIY5xo7fJf80UBC+BEmO
	cWMgq4XruEHJB8QijW52GnrkOCQxERnbqO5esQkS+UY6PopNJWepOBmXmOrmwO5NLFHd6SKqZ1DsL
	riCSNtDw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdidh-0000000CjCw-0nSn;
	Wed, 16 Dec 2026 06:37:25 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdide-0000000CjAo-1rTb
	for linux-phy@lists.infradead.org;
	Wed, 16 Dec 2026 06:37:24 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1bMhO1573699
	for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 06:37:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9oitFPC/eiFc6h3OGOIJhq//XmKrPPmRF2MYBjaBNlw=; b=Cy1qI46kiLhBrNdu
	AYTuD316caOOTGBRdOZAUqtZ04tcsBsxKLiXemmsBxU97snGroqym2q2pDP2H+M1
	CtuMLyuXfij638n0fb3/GI1ECCOJFlzDBUPUpQEOFhigvENRDYEaOaKVDZeXa9zL
	WBodzmE6oX8CZsrn0NtoIhyrw5JQ4s7XNT98ecrt1HAIUD1oYx8C8F6pEe7UmgpI
	/eX68DlvMDB5zBmxZ7jJltJesVOvYUpXOXxZgv6Ru9sQnr0D/DU8dpDpvkFVRjfP
	x3Eu1NhjiAPyLWN5D0POoa1LBBH9Gq/yAV/KlGHLaFWQOrmci9d75zyODOrjS6gc
	NPx3Dg==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk7w8uaft-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 06:37:20 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cc4ac5feaa4so1031822a12.1
        for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 22:37:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797403039; x=1798007839; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9oitFPC/eiFc6h3OGOIJhq//XmKrPPmRF2MYBjaBNlw=;
        b=bVr/h9QE0e69vAjgb4duiQFyb/3UL7Bh8nwZ4k1f9y+xJv9nwllgczsskhwZkEaSG4
         QQX5woNagjQjJeZdAcbacNUp7L0cUkHG1LI1WIC+j/FfbpBisgIg0DXJd4xegyJYIl8b
         /Q7woNrky3cTa7TNVNv37gjOm6AS9CaycsMwhhwcB6M6Hl3mjlBeNpeRHHS0/XSAADmP
         4ekXMjGfMCYEjVHiMIR3O7Gjrgu/egRX9KtAzLfW9JKQFyYQZmdNfQjZsn6KeZogTqgj
         Yp4rKkPLmoQ0UFFr8VZFu8385Cs2/fVj1ss3a83ArkRmZAnSU3otM+PU0lXnrYK7u14b
         enWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797403039; x=1798007839;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9oitFPC/eiFc6h3OGOIJhq//XmKrPPmRF2MYBjaBNlw=;
        b=qOswWeg33nwR0APKfDGsP3+/iGuti0QIB5XflGL4sXT+rVosjw/Ulz+yqyHVNV8gzF
         R+N3cKA9ZnhVnzOgqH9fCkqVkqAHfokoTM1eevkJBSiOlwyCfQxV9YZMEFwY9CurNn9m
         riRIjfZQxX5xzVT0+v+G+/O0IFx5ILDIM5IzK/yb0f4STucpxZFZgcHcuWu93UfZuC96
         Gp1iDEYdSbeqv/DzkD9jsGHOQ5r+vkiqdS+OAGolNP/ij2WYC76suS2t/tyqCd+b+QG0
         DxnNgWtibqh2F4mUNbCIcxNlvdsSEiCtJuQsQJYuKjBE2Ng/R5PtDezIBLIXTdrQOrIG
         EkgQ==
X-Gm-Message-State: AB4q+uG6Pr7jhQJpyyLVxpGyb+APDSiK311yi8hOXWPi8RM6FXK7OXV5
	cmhH3dQtmgljZxf/Uyh7ULV0YMF/FkrsJvAzp6jBdYHn1Oy7rKQClXV3DqrFyjN6g3v2kuCPXp8
	aPZc32ty4K/AF5u8NlPZTVmnERwl22Z48ghIZnSk97NyTmidUx1cR6cez55HmiSi8rla/
X-Gm-Gg: AZFdTZd+Eg6iPKvwCYdkjJueMVN0VB5qH0enmkSJT8p/dRzFwTvPcchOPKz3PaBRg6P
	CXd5X0rIzeq4Uzxoqz9F2eIVdr3dX5euVbj/S0bz7AZmc9hWn2w02tQRqVJaKoN1FWOCCwPS3iy
	ld1sRP9WQeju8JHdw8KMuGI5XFYkwp6pttYtJpiPh1gYDDKOuAynXIzsQt4SdnMRQzfMoWdzkFy
	k+q/D0Lkada5h0NhPIOwOVOiR5m5gTwrtWRhFtLrtcHhhmIH0+2FQBMSzsoOlvXAnpM7BX8LbxT
	SgyIoGtmbNLPi2T0uuQYFOsaMBJ+6NBeSqkROrK+RQi8A9/sZzuxgAsuQ/xzoQV84bLspDvnlCg
	YWM0LK/wtpBQYZR3irmJO3lQoUSPnpGfhXAscwX9jBh54VljyV6fSU0ikWyaDldnk9QIpAIk4cj
	9/CaLY3AsywXcO
X-Received: by 2002:a05:6a00:408f:b0:8e3:c5fc:8de1 with SMTP id d2e1a72fcca58-8f08cb1aad4mr1204711b3a.21.1797403039560;
        Tue, 15 Dec 2026 22:37:19 -0800 (PST)
X-Received: by 2002:a05:6a00:408f:b0:8e3:c5fc:8de1 with SMTP id d2e1a72fcca58-8f08cb1aad4mr1204701b3a.21.1797403038939;
        Tue, 15 Dec 2026 22:37:18 -0800 (PST)
Received: from [10.204.78.119] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7970363csm4137588b3a.10.2026.12.15.22.37.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 22:37:18 -0800 (PST)
Message-ID: <9d6e21ad-38e6-4dc3-ad7f-91c38ba4215e@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 12:07:15 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 07/11] phy: qualcomm: qmp-combo: Extract common DP PHY
 init sequence
To: sashiko-reviews@lists.linux.dev
Cc: linux-phy@lists.infradead.org, vkoul@kernel.org, neil.armstrong@linaro.org,
        olteanv@gmail.com
References: <20261209-glymur-phy-v3-v7-0-f4fbde8755a0@oss.qualcomm.com>
 <20261209-glymur-phy-v3-v7-7-f4fbde8755a0@oss.qualcomm.com>
 <sashiko-outbox-258520@kernel.org>
Content-Language: en-GB
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-258520@kernel.org>
X-Authority-Analysis: v=2.4 cv=DvfDa2/+ c=1 sm=1 tr=0 ts=6b2231a0 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=gzLnNH_8mKbfO9uZ4OYA:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-GUID: cWrq6O1L04ie_ojb9EE6m1dCLxlKK4gx
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyNiBTYWx0ZWRfX3dYk17+nxsJf
 5nNnGtLcBB2e4Hn1l79hfQUpgvEVRkmZ7/V8KtW5nNqHf/OBdiEhoAwvX7QOIyi4P6B42vdJGbK
 7COtPIGPEKrtgupt8oeldbJZSm/l4u0=
X-Proofpoint-ORIG-GUID: cWrq6O1L04ie_ojb9EE6m1dCLxlKK4gx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyNiBTYWx0ZWRfX/dJCs8FbP5cq
 1Onch6swi6/l7+9ZhVbwjqASVMVkq/ikCaldauITbLM5P70hIsaNown+YdPgsaygydxeJ9thDu3
 uI1q1f2coXkEv/AAClOFta7xjylLfT7Gnn4VUc9KH9dHETZNca/VDItQcxX2Jwa53M4vWHs3wpK
 oSuhmaOxBgi6VbxB2zkNKkx31bNiEkBATuGrgUeWmVPovhA+P4hf0LaLBRFwkuxV3Lia2E+VW0C
 av0QYC7n2IQAMvjW0GK9ctO/CEVDzFk0JtkKRC04xcCO+8AB6IF7b4m4aQVzXNtoRebcnZtC8k6
 Ih8t1BJF91qelv1OJlKi+RiLAdoDdhGD3jx3rKkM20KOZGt1JWMeSF2WIRLGRumgyl5tktr1Mb3
 dw16qRN7jtcUsweO/Z8koZ9hpNl0gul197kioJPMsWyaXQkBhcemDOX3NvT0nTrOnHbsUwUsvZG
 RUEdF3WUnTBKrkEvopQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 malwarescore=0 priorityscore=1501 adultscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160026
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_223723_016121_15676161 
X-CRM114-Status: GOOD (  15.56  )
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/9/2026 4:04 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [High] phy: qualcomm: qmp-combo: wrong caller updated in
>    qmp_v4_configure_dp_phy()
> --
>
> commit 31204863396b3992c88e538fc84f6cd7d348212f
> Author: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
>
> phy: qualcomm: qmp-combo: Extract common DP PHY init sequence
>
> This commit extracts the shared DisplayPort PHY initialization sequence
> into qmp_combo_configure_dp_phy_common() and refactors
> qmp_v456_configure_dp_phy() to call it.
>
>> diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
>> index 2e109b59f0094..8d6d1f6a1440d 100644
>> --- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
>> +++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
> [ ... ]
>
>> @@ -4019,7 +4037,7 @@ static int qmp_v4_configure_dp_phy(struct qmp_combo *qmp)
>>   	u32 status;
>>   	int ret;
>>   
>> -	ret = qmp_v456_configure_dp_phy(qmp);
>> +	ret = qmp_combo_configure_dp_phy_common(qmp);
>>   	if (ret < 0)
>>   		return ret;
> [Severity: High]
> Was this change meant for qmp_v8_configure_dp_phy() instead of
> qmp_v4_configure_dp_phy()?
>
> Calling qmp_combo_configure_dp_phy_common() here skips
> qmp_v456_configure_dp_phy(), so v4/v5/v6 platforms no longer write 0x19
> to QSERDES_DP_PHY_CFG or poll QPHY_DP_PHY_STATUS BIT(0) and BIT(1)
> before configuring the TX driver and bias registers.
>
> Meanwhile, qmp_v8_configure_dp_phy() still calls
> qmp_v456_configure_dp_phy(), leaving v8 platforms executing the
> v4/v5/v6-specific write and status polls instead of calling
> qmp_combo_configure_dp_phy_common() directly.

No, The change is correct only. qmp_v8_configure_dp_phy() => 
qmp_v456_configure_dp_phy() => qmp_combo_configure_dp_phy_common()

That is just a refactor. Polling behaviour is same for all the v4/v5/v6/ 
and v8.

Thanks,

Nabige Aala

>

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy

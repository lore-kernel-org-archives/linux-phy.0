Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21DA3606A31D
	for <linux-phy@archiver.kernel.org>; Thu, 17 Dec 2026 07:25:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NUKJMlMt;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B3YAKKbz;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h/aFDqJT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:Subject:
	MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=M6Yrkwsy2xM/NiKDfoT0NyZmBSQYh3Xky4Y3bKE/4GA=; b=NUKJMlMtPY8490gVa70gr02jVA
	ZpI314GXvngu//Dws3QbzQ+ccBmVGdnxFX1xe3hR+tV9cqOHQJWE/EjxnLnmlmbNX+qB0fLNLmaOP
	+w6OaTjstZxRE2ZN2n6NLcy63fGbgxC5ix0dBXCWXPf0aC/JDQhdkO/j2APF2AUvSRmabJkqvzoKj
	Ui0FCxj6ZR2Fi/Wh9HqNOpJ4+9ge/CTp4yjaEGGwlgPvFgjAOLHWX2M9Hbivo77UwYYxjYC8uxL27
	j2lIG80EVUq1RzTPWthutRo9fLYKlK6hKDMxvyO03oQL35YhDSiW6qMa0Y7JZH+2iRZrOV152c7Y5
	ESiKjoSA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe5rN-0000000FxJv-3fEH;
	Thu, 17 Dec 2026 07:25:05 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe5rL-0000000FxJI-3JFd
	for linux-phy@lists.infradead.org;
	Thu, 17 Dec 2026 07:25:04 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3b3vi264459
	for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 07:25:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WTfSaJdV1+cJMhFxMegVWis+OWrn8Zn9tQFJ99h4Wso=; b=B3YAKKbzrHPnGV9w
	yPpC0MU4fo//AnIrxnhao/dsMUnm7PU8ASwDeUOCwKPN4EcJI5Qqsx4pq4PXu6A1
	IKHO2ELUIMHZ1qgWla7dh6LkjZuTGjtJof5UIKEdhnGdSl/1SmBCPWsFmZY2Tee1
	BdlPichApJVxP8wKxuyHJKA/oLo7kgWbGRCv5ohMqo4oOsIGk4dCpdoLqQuuJpSc
	8oxcIaYJWVC71SFEcScvSAWFYyOQCcbLUxxVouzchueY8BKCiJoc3+JLv9Xze22o
	4oirXBuW8rGSXU1eGAGZSGJHKqQXmPrmomXGwpilYwLqcyqRLlNrJEr5KiKYm85f
	86UjgA==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9cuuve-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 07:25:03 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e3cce972adso625596b3a.0
        for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 23:25:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797492302; x=1798097102; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WTfSaJdV1+cJMhFxMegVWis+OWrn8Zn9tQFJ99h4Wso=;
        b=h/aFDqJT5XC7MFVLXOTh7uOsgaWYiubIkz2pu+6Sk6D58V0/94O24BFuJgz2FjpJvN
         LW7sIymNldMhdXLDhu5zLlv3tg9RJNThkyWAJt05GK47u+cN55/ytPR76tJdqeqj0w+W
         gA4lZ7Mfkp2LOi0CdC6X7fA26oLEQReJiOd7MWrf06qi69u5RA9NmRHrbHOrKLfGgHEZ
         qYZxS/ko9l4X07S3niXYPPLx3KczVaecG9PoZQXwUMHD9wMtwKuiInC2ygGyJRqUyvJ7
         e4XcdA4FjUybS5mlR4EoJXgHFu11SUQn85xnPbWa2RF2vQKlRERHWMKit7uKQRFpmT8j
         YNTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797492302; x=1798097102;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WTfSaJdV1+cJMhFxMegVWis+OWrn8Zn9tQFJ99h4Wso=;
        b=I0F2EkFY5zf0nOICFGkIKQFLfx1SG0v+saDtY6ml/I3AjYAS3NNbjJqmo2kcDZQIGc
         S4Xa8gzvVFdyoNdZwJl2x9cgMURD051lDWWVo44UalbC8R6Wg2zEL5NmtlobKhtT5qgY
         Vx+2Yx1vc439yGPltiM6BoSkcpra6d1A0fAL/us5Go+sH1svdP8NLD6W97F5OBLlPL8J
         UwPdKlVIQYzmi9yPoEYXyUyxuc7bcYLE1MsaF6gIJt3n7ZbSs3+QEjWAGjPIeG2RB0v/
         /3bOYj4RVOsOaRKxRxW38GEpN2EoBjrFvKNmEaoZpHbE7BYbwCcL7JWZgeHjTB989cxu
         xC/Q==
X-Gm-Message-State: AB4q+uE2h1jThkrnX4IfJh5NJ6SsHwkKHzCtlTIiYbblTiIFikJShzLc
	G0biS749xH1CjIL+wJqVvmlAg0cfkvg21cuDjAFYVi7vF73P9k/qJrdjSclIPIZObCmYwUwqajc
	V36vFT1ePId+4By1YVfBMjAdnAT45NLTUzvy2zdy+GYZh4bU9rdK/sN6exRxTd6sZETlcitlE+S
	qw
X-Gm-Gg: AZFdTZcyuoQE4UNlkrt0RU2JVg2QGBlYbZgcipMN1Oh43BZbah0rQmY1+zP/dPQeX5V
	5BQJS8gC+9LFUugSbSSV6XyGiZqOfmHalP7jJr5CcqtQpvD8QK1kTKHfUVcQ2am1lKjlUkC7Nfz
	M+1OmApo+bY7kqTkyshw95ZN/eJX3fYniBNBqXgbXmGpfOjCsrOg6pa29Nn7Wyyf9MykpIfu9L+
	yZ+QPAFKBwOq6vvqU1zvl3ogMRYAFu6D6JOkKgV23/2geHkGyXPl/2afr4dxowK9nsVYIUp+D/Q
	DBZcyHa+TeBzKVQZvsmgp1tBo6KgAyCF6yIMJO6+OxH7a+Gi36RSg6KcSJraObSx+CppmtE2rUI
	hGINLE0TPblGNXM7BtGpmhpcnBLYzzArWYudR+RW/+xklBd298Rrc3Pve4Gieg0aFwJAGtfFavh
	uJE9a+gRduVOs3
X-Received: by 2002:a05:6a00:194a:b0:8e1:5bda:7c2b with SMTP id d2e1a72fcca58-8f213086df3mr722715b3a.50.1797492302245;
        Wed, 16 Dec 2026 23:25:02 -0800 (PST)
X-Received: by 2002:a05:6a00:194a:b0:8e1:5bda:7c2b with SMTP id d2e1a72fcca58-8f213086df3mr722697b3a.50.1797492301724;
        Wed, 16 Dec 2026 23:25:01 -0800 (PST)
Received: from [10.204.78.119] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a5a0b12sm7530533b3a.50.2026.12.16.23.24.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 23:25:01 -0800 (PST)
Message-ID: <3acc3d12-bb73-49af-839b-acfc6eb7ece2@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:54:58 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 01/10] phy: qualcomm: qmp-combo: Add DP COM v8 header
 and fix register layout
To: sashiko-reviews@lists.linux.dev
Cc: linux-phy@lists.infradead.org, vkoul@kernel.org, neil.armstrong@linaro.org,
        olteanv@gmail.com
References: <20261217-glymur-phy-v3-v8-0-404b959b4d03@oss.qualcomm.com>
 <20261217-glymur-phy-v3-v8-1-404b959b4d03@oss.qualcomm.com>
 <sashiko-outbox-274624@kernel.org>
Content-Language: en-GB
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-274624@kernel.org>
X-Authority-Analysis: v=2.4 cv=G+aJgNk5 c=1 sm=1 tr=0 ts=6b238e4f cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=mO8_gwkcAAAA:8
 a=Bl-M3nNObOA2T15p2IsA:9 a=QEXdDO2ut3YA:10 a=OpyuDcXvxspvyRM73sMx:22
 a=InTEqNb8lIr1xazlwGwc:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyOSBTYWx0ZWRfX99OdcFsDpl+Z
 XMk2SNuqbTjhEbzZkDi6fkMeKuwMFYN1RZiXoJJfokAJDorRa8rCE8c1RsmlNhSSLNzQIaFkzrw
 zzJM818WtjCE5R+2kXAZ77Fk+sLqlzI=
X-Proofpoint-ORIG-GUID: Xno7Fj-5olrM87Zl9DpnD63vda4MHFwd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyOSBTYWx0ZWRfX+2coIOAWtVh2
 hHh1mVNBFpnF2xU3P6y8efqQkqG85hNT9ZINuX4UwVmQzCgQz+2EAekUxWQzxHpQmsP4KmDbwgd
 ZXT3t3gWWelWtF9yese+Wr98/Uqw+VvRZUnfoFVaPnedevoqb7AO3FD6p5SDI74+Mt8SO7m8a4p
 giW8Or+DX8G0SaFoNcLiUXYiQtUsOGmPfpzvw+XVI3XjJju8ESEERlJ4StAqR7q5l3yV/sukudh
 srCWsgM7k/cftWFDS9um/HqjmHW5rSbeutj0i5gJvDDScVO8JVKiFTf++7X/uDCCMIP8immfcAZ
 3IY8dY26pEt5Ddd33k3UviuMV+VuJbuZj49WDovmwcesXMvPvVeWEeUXqrsHZ8qmce4SYf+ePRW
 AZATcfAPNv/CQggCMNqoRDZUoclaAsc/jMD2kd3mPQ9M+ZdMdPkqvuUQ1f55D6FIOImTALd5n5n
 nxxaZ2mSk+Jkj95/V0A==
X-Proofpoint-GUID: Xno7Fj-5olrM87Zl9DpnD63vda4MHFwd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 adultscore=0 priorityscore=1501
 lowpriorityscore=0 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170029
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_232503_839976_E04EA0AC 
X-CRM114-Status: GOOD (  12.24  )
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/17/2026 12:17 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] phy: qcom: commit message claims to add existing DP COM v8
>    header
> --
>
> commit 8ccfaa2d03cb7fe45d45d2a8e59f2c1ceedc8c9c
> Author: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
>
>> phy: qualcomm: qmp-combo: Add DP COM v8 header and fix register layout
>>
>> Add the new DP-specific QSERDES COM v8 header file and update the
>> register layout to use DP-specific status register offsets for
>> C_READY_STATUS and CMN_STATUS registers.
>>
>> Signed-off-by: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
>> Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
>> Acked-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
>> Fixes: 5b289913959b ("phy: qualcomm: qmp-combo: Update QMP PHY with Glymur settings")
>> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
>> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
>> Tested-by: Jeff Roach <jeff.roach0@gmail.com> # HP OmniBook X 16 (Mahua)
>> Tested-by: Luke Macken <luke@phorex.org>
>> Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
> [Severity: Low]
> Should the subject and commit message be updated to say that this patch
> includes the existing phy-qcom-qmp-qserdes-dp-com-v8.h header rather than
> adding a new one?
Yes, its mean including the header file.
>
> The header file was already added in commit 212cdedcac11 ("phy: qcom-qmp:
> qserdes-com: Add v8 DP-specific qserdes register offsets"), and this patch
> only adds the #include directive in phy-qcom-qmp-combo.c alongside the
> register layout update.
>

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy

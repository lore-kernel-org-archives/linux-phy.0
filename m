Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5FDE606A31D
	for <linux-phy@archiver.kernel.org>; Tue, 15 Dec 2026 12:34:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=k0NwUL+0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y+BaP+Qu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gO0hMXFx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=lNdgMUy/yPGDqlr9AunBiLjlWZYwXs3oMj45IIXS+1g=; b=k0NwUL+0zfo76yAtKlYe8/34If
	ouHF8KKbSVXo2216w7YvntAzseC1lO/45rhrhE/BGgLEqnXIP6IlRm4P13hHRNYjeU15JFyt9aDyG
	PFDjHIOCgFyTbC1kBmNaAUwANaMGoY6mVEb1fPN7KSMjZAuLQ4LviUdkOOX94omcjVkKp02GFGRAM
	iMmmuN0it2v9WGxoPbYA5RLoBdDt+fAcFQBxXKevRTnFHNyl0j/EsfIfd5bMlUOessH1dxfC/9PHN
	5KUuPFM4ij8aREOZfmx+8F9/BRs1qc+cjCzuxoKb9ZJz7AJUA6K0+3vwnrIwXDcJbuJEWJO8rZeFB
	8ZCWEP6w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRk3-0000000AVRz-2GTK;
	Tue, 15 Dec 2026 12:34:51 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRjz-0000000AVQU-3Zfp
	for linux-phy@lists.infradead.org;
	Tue, 15 Dec 2026 12:34:49 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFA6sXK144710
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 12:34:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=T1L42+60CxLy2+dXjz5TriTK
	MXs7H2WRi2rd2Dz69Hs=; b=Y+BaP+Qu0U9wOQEA3FCB06+hrx2TEMDpE0EZ0L3n
	AJylomz/bisp7RMJl47sQBoUUVNaOOJRviiwysdFWQiShoYORTW2RGeXIyKQTYmt
	WSDJn221ZufMnTa70vjXk4Stu2DZ+TsMJp18x6F0dZo83nU1BebYgNlXoy/VflV1
	W/ikzNFFbmROtGxVJEH7Nr1sLYfPgjvmfRNn3wq12T9bZTkTwFHzpKP81FVkevK2
	p+ex6mfoyKvRdWA6Zmu1MDGrJimRQh4VAk8Rm6FvUw/05E6t6fzTZfcJr4Gm22ud
	nM4HJDMXRKcqgYjzu/JO4KWkxj9rKObtwDiSdPEIBlxvcA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mhx7g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 12:34:46 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-560292e4c75so13334841cf.3
        for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 04:34:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797338086; x=1797942886; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=T1L42+60CxLy2+dXjz5TriTKMXs7H2WRi2rd2Dz69Hs=;
        b=gO0hMXFxEUpvw3mlb3mdhTr6x3aNbB6/9ALowuwXLdlN/jXi7YbVGzvXjxCHvSr2sv
         VTHv4Z+sHnW7DczQBDha0JPjfplYWOzJg2dCz+JbtKaWlwlp6KE9xXyszHDGoKtOgjh/
         WhfKfxGF+AVKP5g5KT7YLEo23ejxfcfj9A7Mw3soCoRTaLlW6lrnAXeVeVO/SFnbcMLE
         nUEaj4mVgEkm1Y53opIeax6Hco7sWQiT+H8QTeLvrQL57hpZX0pSNKOCNPs8ZtCjf0+K
         Ynm+ScPJx8l9VKt/7rM0zb6Wd6W0S4wb+TW2DCTnsyo9Cd4UpwoxxdEHIMvV9RXSi8fL
         3MnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797338086; x=1797942886;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T1L42+60CxLy2+dXjz5TriTKMXs7H2WRi2rd2Dz69Hs=;
        b=z130ZyGmwbxEkIfrtjnihOKPXscgXdxNaYMbKaFXeEhA14bmlq3DzIAu03DERS3nCe
         EuPSYgznHYuzvoeHIZ5Zj+ZyaNY7KK9nQ6oSgIqtz5AxwGgiRd9aX7RcYhxWLwsFfB70
         gpYNVBtkHutx80iDZE/EjOKOcy/hR6uH27giLqbEh89EmkMzgrLadNwTrwOpmnQoqmdz
         mfXXm27optVAUS2eAKolVcnPYaXuP4BVFtrMb2WMxlN8exh4uYzx16FAiaqSO4Owxzg0
         IC5VgjdgmyLg/nu+v1+yrShFahY/Ic3KZwQDOcMhJwAbtMnEx3lQNBcEEpf8SpR/uB97
         fYGw==
X-Forwarded-Encrypted: i=1; AL+hErEufi5QzbfmM47MCUB7IpjZ+R/PB+ZHIhVzX6AN8UhpGexkiSoZJUk0I5QSnGISlOfMfdq90gjL+sM=@lists.infradead.org
X-Gm-Message-State: AB4q+uGGw8MrSfoxCMAdgKs13OLHfwLhGo04dm+O4ZKsrXYij/jKUrm7
	7IeoD7uz31oxDkjl+KlhxQYCM/wLeQ9CsttHLCuFHOFmgRaOnmMh7kexwTW04pdY6zMpENs9jPS
	o2zqmYwj5OxNYua64BYfBxNc1iCvHwAjK5Z4z6k3wNp7XGp16rag9lmVZV4eQ4fdd7jCz
X-Gm-Gg: AZFdTZdrfU/kTXe4PPxomN2+Qn6CwtnNzrv3FPVhYZgjkvid5MHvaN6+/hKcGeRqbWd
	wr0LNCkWhsVmcNJENBhVb1NbDg5LZKxhTI/VWvPwh/U+6/0WzBDWh0YDjwCknQKAeMNyuurjxfu
	VGR6jZ/4TAauwywIS/HipQrzSWQj9/FnTzka64/S6t6+VLvvStiQaBwVg5YYCLTnMlFY6l0NLYI
	HNugOrCL4mksFMZ9Wm6+UEU0elM8BkpjObQsOCwfFZ28uxMwXG+xJM6as2+3kKfO1MKow7ONyxh
	I40oBM+Av+gaSYtNrZ0BkdbO+/OQe+Un1AL/iiMU0/ungnfbJLphA9LiNyHjZzv6290YXkjHMlh
	wes/jWpuTkfNObI6vZHAqiNpgYeiUFE/Gk/wqoek7JUe0QmvC2rfH/Vecak8DvPkEhJApQ4rDew
	==
X-Received: by 2002:a05:622a:a582:b0:537:5488:de83 with SMTP id d75a77b69052e-5602fe02d23mr37627371cf.54.1797338086048;
        Tue, 15 Dec 2026 04:34:46 -0800 (PST)
X-Received: by 2002:a05:622a:a582:b0:537:5488:de83 with SMTP id d75a77b69052e-5602fe02d23mr37626581cf.54.1797338085400;
        Tue, 15 Dec 2026 04:34:45 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8977c55dsm72987875e9.3.2026.12.15.04.34.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:34:44 -0800 (PST)
Date: Tue, 15 Dec 2026 14:34:42 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
        Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-crypto@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH v5 09/10] arm64: dts: qcom: Add initial Halliday dtsi
Message-ID: <wo4scdztuqmsdrfuiwjkosyxo7jz3pzzg3bkpbt2nqf7f3gemb@kvf7mstd2gkc>
References: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
 <20261210-halliday-dts-v5-9-43cdd5b695dd@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261210-halliday-dts-v5-9-43cdd5b695dd@gmail.com>
X-Proofpoint-GUID: LmZwFvHaC_sgAO3o_ADkUXNdQPd0EhPV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfXyGF+g0T7joaB
 U+o2b5OYketoeOGjx1BfJdhU6WpY0xF1KYSNPQ72u/y6K/hPO+5niXRWt37GqI3VrNVsMpkzR9V
 yFwyA5bEc9Y3OIYL2qBRkk/w2ORh1MokJXvjhlZw4qTnaM6+IpO7af9zIPwHZSIp5OY3Jr5d/ws
 h55F42OG4DM728dhgKLYjWdg31p2TDG2PzGzA1vd+fg5O47qnEkmNmcE5Ts+1YlW+LQRJ1mvVN3
 zSS2fbyZVAH0QylfeIfNLWH/JEIO2zQ0hS1iLC461x93f6ogfY/n3Q5B1PR9VwUCzzHnpTeDpb6
 ZlP1uPdrbyNT0UGb9hLZiXku7x7nsBB3c5J4ztbaN7bJlZxJLgND0wLV/AggPmVWu8RctXMaqW5
 DwzqaiwwEhKYr1zdqJXKMKD7hnf+YK8pWcwv5ZvjquhW0qK/0GvnuRVd/8JNg1/PfaUs6D6/4QU
 9Z0h6K65xMFxpdyj/hw==
X-Proofpoint-ORIG-GUID: LmZwFvHaC_sgAO3o_ADkUXNdQPd0EhPV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfX9xsD1gTkk31R
 cCNem+69q1sZUdE6sIFYKxxUmD0/mMk3KYAIA61mmHnXEEU+teRd9gfiYO3C4pDSsIZfyuAeROR
 DQxBCtDrmWuACB3G7Aaa7AyqVHaAkic=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b2133e6 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=LhRocqwud-vUSYytIowA:9 a=CjuIK1q_8ugA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150049
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_043448_032714_0D4663DF 
X-CRM114-Status: GOOD (  12.26  )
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
X-Spam-Status: No, score=-10.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 26-12-10 14:20:49, Stanislav Aleksandrov wrote:
> Add the device tree for the Qualcomm Halliday SoC
> (SXR2250P / Snapdragon XR2+ Gen 2).
> 
> It describes the CPUs with their idle states, cpufreq and OPP tables,
> the GIC and the PDC, the timers, SCM, SMEM, RPMh with its clocks, power
> domains and interconnects, TLMM, GCC, SPMI, the apps SMMU, USB, UFS
> with ICE, TSENS with the thermal zones and the PMU.
> 
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy

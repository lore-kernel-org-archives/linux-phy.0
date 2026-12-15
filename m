Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43D5C606A326
	for <linux-phy@archiver.kernel.org>; Tue, 15 Dec 2026 12:35:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JUg7hIY/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eE6QTtsM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QwyFbW+G
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hMiW2VA8ZQoNqiGu0uVJnO4rAkvJT3gnLeQ0JXmsP7Y=; b=JUg7hIY/IWrtm16q+1q/2MnmIL
	iga0KoCVa3hpjk2O4Z2O7xeReaqlqLerjk/OAV0/i2sYKWTqBBaVxLFw0v/8MWXLwQ1zqx+st3CHx
	esRlRI6SE5X+m7VuCu73Cq/QtJh8sretQzJ+b7OGkeqxJ9CI9ftkiGrgtJzgHyChixgNuXPQpSgoK
	ScLFdE7jsb+l5N7EfpnVAkpk+StYvyC6OrTkYHaE/kzbweup3vYqDp6xHOeDglnRs4Zroe43si3xE
	V6p0mgwYhTQoZPCMu6+Lu7xSCMdBTq9ANgWEx06j9nDx0/hXVz/+oYBcZpDqKxpIl3W1cKXD/5THl
	MafXkwAA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRkg-0000000AVas-00ch;
	Tue, 15 Dec 2026 12:35:30 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdRkc-0000000AVZk-2V5l
	for linux-phy@lists.infradead.org;
	Tue, 15 Dec 2026 12:35:28 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9FPqA2763117
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 12:35:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=YD//LBrQTM6vPfjIg9YEM6zB
	ImR9UcG4mszQNvIYegQ=; b=eE6QTtsM33Rb10qHw6VZVhc6rMlIZRv0amDDyCW6
	0Z/tWsM0Fgq+ii6OYB2yq3iiusfyYwxu56uKT1brriiz5sCiEnwD+GPUAquScOm/
	0HbHIsFP/Kl/r//3vvnRNH9Ly10FexuAbT3XcNMyx/NTlo46sUEzSVbUrNVAxagJ
	BHMOvdQWY0IT/scEcHCepRAd/+mjra6ijzIcdRTeIr136WWVevDowNjNWtjxlcIK
	MRu3TlM61lJi2O1Gw2sERsWQhDKKbSoC3PIu2qkWB7dWVkjDWGxB+uWwffb+FTDx
	7VRrlNZ0zpibvpDqIInGqfbhdp6SdzDNYz0G3mupehvjCQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5sbd0m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 12:35:25 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-560292e4c75so13347661cf.3
        for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 04:35:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797338125; x=1797942925; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YD//LBrQTM6vPfjIg9YEM6zBImR9UcG4mszQNvIYegQ=;
        b=QwyFbW+Gb6zr8DidAy/0L7KyV5KXqHKJHE8gLfJgTXjXyK0/m/iEu2C2Vt5uFfg9RU
         kgqlUV5P36XIKOWnIEJJ/YMXYuI46iwrYUl6sqcvma7UphaqrJv+LW4SseWFCwN7O3Y2
         3xR4BM6TZzm5YBnvTSY+nqXOLrRNexwhbGc7ZWLxe3YVZUiIFm/SWrYxJON3p2CKIByK
         1byptY7vDXbSow45lc8XT3MUwHA6srJDSnOH8zF2VUfZFDKIrxiibp+hABiHdD4AC3oN
         og3ZS8hUplNZmlsKMb6MLjWu8fYNFAg8jRP5q+dVzpEuj25I1W6V8bijCbl68ZVc0PMz
         dymA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797338125; x=1797942925;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YD//LBrQTM6vPfjIg9YEM6zBImR9UcG4mszQNvIYegQ=;
        b=m73XqtlXSrySMETxolT3LakwsVmgGn9bc7twOdcquITv89Ly6JqGDrFb47n5VH1iBr
         j6Jg9GtgUz431ZZnOwnzC/P76HEgRSyGVVVhQLbQNCHA5akD1IEPTA4o/o7MFVkSDtJ0
         qfeiM5cvGc0YwY98QMkLGth/JsELa4E24ZdNAc8F/xQ6Wnm9YTGu8QAmFvqr6jGuz3rD
         jPwbV4ec6togbpYtdDN2memk0y4PSwQp/7aHwCAldaX5I8s3q+bt8mdTF2PKjno0zEA4
         1dbBsIHXp9mW2huy/kgIngZtPsYm/kA3kPT3KzqpgG/7+ksyBA9zH9QFWSgIxsbw05C8
         xrbg==
X-Forwarded-Encrypted: i=1; AL+hErEHduaA5JHcV7kS7mtKRTHOK6qhNuVhK1Wvsl9vAvdvSuc5whfxSF2gzgD6p0bp2bZ5j9kNFwUbXIY=@lists.infradead.org
X-Gm-Message-State: AB4q+uE9r+vRLjsG3P81oXDU9aHhTLzTT2UYNp2PRrDfTINfqBIREuPo
	BfaT8w5+fI9SdspXIBsd6z4BigE7cMxfHqGNUGxhDbPGyJSkt6AuR3+hWdPTuWkPxItjeLMmCZN
	LG/Kc9RLEqAUq+GWfUZvMTZk1vrWKKPk5CfzwB8yK6FRQpIu8eT5nTJEkUHXspVo7Wih2
X-Gm-Gg: AZFdTZdX6s1ETG4lOi2vsfdRv+3Ab7ZneGKcB5GGvxS+CI8AMN/yV8qXw9wRfZPUCGF
	nZ5/2lrdHPwY6/++aJ5xMm3Y7uU2xOVtuVpU5pviuDZN0WmnOF1pvnMZPhVmFxI47XH2uOXXE9g
	FKnvgPoe8jViiePRgtl0sG2RMNJ/EIyIVoCCh8XK6o/5Mr28CDkyk6x+vlFLkjSs5vAAtk+oQXL
	smcNSDOsGbg3irmcP2zEbjsh+chVCtU9K9GZi5M/DNOlAwevGbrkAB+H52kyakt2JOWjL6E1O0o
	glBv5i+3hcR9bZwEd1+ROTabTumcOHuWOUVPw8EmA2peSRU//X5K5uma02mCjzI1uO2UfrNAijM
	LV8ej5/yJRe4D1n/qxGQqd3UD1YO+bZxxpSjoAH1sC/VFVcvMkaN2dWF3ntCQXd6D9C+076HoCA
	==
X-Received: by 2002:a05:622b:204:10b0:560:2bbf:8dd3 with SMTP id d75a77b69052e-5602fe3b76amr27484201cf.70.1797338124825;
        Tue, 15 Dec 2026 04:35:24 -0800 (PST)
X-Received: by 2002:a05:622b:204:10b0:560:2bbf:8dd3 with SMTP id d75a77b69052e-5602fe3b76amr27483651cf.70.1797338124183;
        Tue, 15 Dec 2026 04:35:24 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcacd4sm42987865e9.9.2026.12.15.04.35.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:35:23 -0800 (PST)
Date: Tue, 15 Dec 2026 14:35:21 +0200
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
Subject: Re: [PATCH v5 10/10] arm64: dts: qcom: Add Samsung Galaxy XR
Message-ID: <yyxepecgjfgp6pwwocmzpvy4y4kdwzvlvkuhmncczvhpqxirxt@rybqzxuhmlat>
References: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com>
 <20261210-halliday-dts-v5-10-43cdd5b695dd@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261210-halliday-dts-v5-10-43cdd5b695dd@gmail.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfX4S3CHZyg6nMV
 6CQoNI/kGOTad3sz0kpiSoudrY9ZdLLWnAHeHR5sLOweBrhG0LfqQ2oNCsXtcpimVEPp9UiNEIA
 cQbe4xFE7VZK2vNUHhU21TxJVy3WSmw=
X-Proofpoint-GUID: DMF-FUEVmSVzcJd36_-26p5xDycOw32R
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b21340d cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=gef0e391dJ086drW15gA:9 a=CjuIK1q_8ugA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: DMF-FUEVmSVzcJd36_-26p5xDycOw32R
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfX1tj7ZoBaYjiL
 p7CrXdP6w5tFBTd5OHElthxIjqHhet7E8ssNfxDkUb9dW7ALfjMB1kEZ6JeE/5p9I5NMPvNKtVw
 s1eLRRXoWgtDpLsSC8/MM6/u6QAOBI8eNY3Cz16+F/knuGhd+piL56zYYUa4MD0wHXg3kN4SCRs
 1B2HfxekMgdAkGfSm6dhrV2R+UjyrS9uNnPDuwfoLo5z50oow+4N7uWXNfaeJM+AM717NZIl6nJ
 Al/MCBddVBQoxY6Ul8IuoQ6aEHgDtzJmN+HsMK3bHCcxxun5EMyHD6AABvJ2nBd04Uqs1bWJ1yI
 vWvaH7sOVvhwf0pjwAsB4f5MVhPckgk/S7rfLD7hvS4c9lmFxwZ324/aPfLN1BJ9GJF+tdW9FhL
 mdGow/ccWTZ8RoGdqkgRBTDJ3NketeWyv6Z0PzZmRVLroo9EuAqsQQ5GJSuMImRK10RjJCTkOb8
 sepkWa/uSGm+DeWf8vQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150049
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_043526_751111_B81ACE2F 
X-CRM114-Status: GOOD (  17.65  )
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

On 26-12-10 14:20:50, Stanislav Aleksandrov wrote:
> Add the device tree for the Samsung Galaxy XR headset, which is based on
> the Qualcomm Halliday SoC (SXR2250P).
> 
> Supported so far: the PMICs and their regulators, the power and volume
> down keys, USB in high-speed peripheral mode and UFS storage.
> 
> The vendor firmware has separate device trees for rev22 and rev25.
> They differ in hardware that is not described here yet: the display
> panels, their supplies and the DMIC drive strength. So the two .dts
> files only set the model and the compatible for now, and the rest is
> in halliday-samsung-xrvst2.dtsi.
> 
> Tested on a headset with board id 24, which gets rev22. The rev25 one
> is not tested on hardware.
> 
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy

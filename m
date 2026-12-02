Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04EE0606A31A
	for <linux-phy@archiver.kernel.org>; Wed,  2 Dec 2026 07:33:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IHpMaT3P;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y1z7F1Uo;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FSVwKFv8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=scRz7baMnfbI0xw6zatGOIYgFYpRBqflzDKbpvtH71c=; b=IHpMaT3PdW+viPxQXnAASrYW3P
	+uBd1kaAd1Hsr3fskFA+NWxzCFb1l4oWmVSrsUnTd7ymsXEHDUrT0PJBI0CWqhnUjCzAgYYEzWiJr
	XHtpJUwqziaInQkpB3tRX1H8/lhVAV/w6ilrBIscQyfDeHVe5NIyG8glAxTOayBnlUyATsoa2tA2w
	FNP/ROYfGJjd0HAopMm1/w7dVsOoh2MxODtqsFrVC6mGBxDQ4VQ/TOGdpFmY0KZI7FmlLds+eR/on
	ZAlZLhVS8AuvJBjQM0ucFU+HaYSeLnOOTiibqRCEpts4nV6h2IFZQE1jRyp1fg/UkNCJrgNPcRhod
	7dxU/oFA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYeq0-0000000AWRh-32f7;
	Wed, 02 Dec 2026 07:33:12 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYepy-0000000AWQq-1sXk
	for linux-phy@lists.infradead.org;
	Wed, 02 Dec 2026 07:33:12 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p8vp3576326
	for <linux-phy@lists.infradead.org>; Wed, 2 Dec 2026 07:33:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1N7og2GqKUhhSLYad5ARdQr94rAhDM1BnmnCiwBxHoU=; b=Y1z7F1UotElgwUVN
	CyvUyh2V7woK/4OXLokz5p/utYXY9FoqhZEe5cfBaNRb1HnFkwAGyT1OqZ24GKsp
	EqvU5XNRzExLA+qaH89AL5UROjv/VSDtn+I/nBOpM0GyiZota2TdVs2zm+sVDKE3
	g9yw1zpRZ+X84SOaFvVNKEqLHqJtZw/bXvtAme0sheMTzmB+ugdMkTKANyqRDUh5
	soiDSCqGlkP0xr5Cv95XOqm7RED2VTac45yhDGuTdkewHi9JEqL23S8ipoD8kCnh
	zx0L3IZyvgDsmH80ZTLFAx6jy+Bfm21jkV4jph/LbsIyu1UvSveUZf8QptW2ujwt
	gUEc1Q==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja3aj2q6e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 02 Dec 2026 07:33:09 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f09a37f41dso96934275ad.3
        for <linux-phy@lists.infradead.org>; Tue, 01 Dec 2026 23:33:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796196789; x=1796801589; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1N7og2GqKUhhSLYad5ARdQr94rAhDM1BnmnCiwBxHoU=;
        b=FSVwKFv8dPjxyQAGi1vxhwSIydSVCzdjnuTmp7zlGJd6mRWp7NhWNUfsfCT0Wu+OtZ
         nmcWSER23cIvMV2ByQaS/SDBzIhkaoE49XsH42ap9NxZA0t1Ded+uAA6b7cBVTGyzJDs
         6jynR7JLuXzQeb2hoQy08qXBKrhQgysrToIkcI5I6gcoQDgK5QlNUuidQRWlmcgAfgST
         0+LAnlR9I8ip0vw3nuvfJS7jZq0D1MKDeKhRPLGRM2QFTbqdG/wuaem7OqrcijUEkg9E
         2PhPmE9Q5brR1T04t8yjljyyFjSMn5V83NzS6Von9wXuXvz5kUaaD7TDSPEXO6vU1gQR
         6BQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796196789; x=1796801589;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1N7og2GqKUhhSLYad5ARdQr94rAhDM1BnmnCiwBxHoU=;
        b=DjbTMsf1wP9RTr24VYC/m1KydIcSLOVt5DPrZuDqg2fd9gEtibWRwW6mBPPkV/XfDO
         mRpqaknN5WQMKoGG1BR2i3jrc8MQpz7swBqvMY7kuTMM58f0PdatDoowTxLO2JPmjnV9
         royhA4l+9ziDrFWtLwrDoDoFQjnv/XagQ5aqF2R1pH3prTDybaERLU9wxcgtL8M+VRyf
         5FH+JAlE/D8fNEcSaBUVKnPx9VzsfPmYf3b2YEsahiZoimWwwETWUOyRgVwiINpqCM+A
         /6UCvYsVFIbUQk+EwIrV0SUTcIUP0ZIvd/3bg6FrmipN2hrXVfXVDT3exjLVq4whdO9u
         6Acg==
X-Forwarded-Encrypted: i=1; AL+hErEryLaVMj1Ojg2wG9ZUjfDpZCrSV8czC7YIypuRAABHfihy94UvwiqVE+LKtjSskQ3icwIjLjpmOOg=@lists.infradead.org
X-Gm-Message-State: APuU4Z8J1dwujRYWm0FQ5bvyFn26XhK1ZpSawovISlQUwn9fveJjZC5l
	5Y7VEcBGE/nDibltsPbMxGTm/0Q1/OEe2RureuWaazTkjbR7c6V3nGPoI6r3wI4UoC6zUar1XhA
	mTHki9uOQaBCC9AFPx1ezr/KLAQaXOAwjGbs0bLBAhG765mDpvO/eH7lC1p8pcFTbtnMZ
X-Gm-Gg: AZFdTZcFGebzAVNKsK6FUBrigwxA5M0RttksYvOq8/7CY47bZ6n5PUWCgKeIqw9rpNm
	YvCntoo9iNtma0VCrTE0BdCjuVTkr85n2bodqDk6X7B4Zg3YLIk6z0+912HZM4QU7tS2gCkwpYK
	4Q09Y2LIMDz/XNwt9ToXSeijoofhMP+DuASnCaFXwTO5rT77iW+4COLTZwN1u1fp+r+2X7Ivh8M
	WUkncS0pgbry2SW3nK73AZv8gq7ZkawcrFch8dVIIrwcFXGPATb6u02reRU/1R4Z2bdVAgeUo2S
	MkdS9knj5+cqqxZzurDxSMBGGw+UMsE/A4q98qaR12ea12fiPzJaDpwtdLjjeG7XaPvQKGpj/gU
	r6IHL/DCvMGc3X5ZlRFc4qv6ujgN01jTKN4qN8XFnrIC2554U0EcCMToA7wv/CDyOqBYV9oJHsO
	0=
X-Received: by 2002:a17:902:f54c:b0:2f0:25ea:8fbe with SMTP id d9443c01a7336-2f03efb104cmr433009275ad.7.1796196789355;
        Tue, 01 Dec 2026 23:33:09 -0800 (PST)
X-Received: by 2002:a17:902:f54c:b0:2f0:25ea:8fbe with SMTP id d9443c01a7336-2f03efb104cmr433008965ad.7.1796196788720;
        Tue, 01 Dec 2026 23:33:08 -0800 (PST)
Received: from [10.217.216.99] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f0c42b1sm195064165ad.17.2026.12.01.23.33.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 23:33:08 -0800 (PST)
Message-ID: <2ee344d6-dd3a-4dbf-b0ed-3120e2b54a33@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 13:02:58 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 4/8] clk: qcom: gcc-shikra: Register set_hwmode_dev
 callback for USB, PCIe GDSCs
To: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-pci@vger.kernel.org
References: <20261127-usb-pcie-gdsc-suspend-v1-0-485a08ffdc6f@oss.qualcomm.com>
 <20261127-usb-pcie-gdsc-suspend-v1-4-485a08ffdc6f@oss.qualcomm.com>
Content-Language: en-US
From: Taniya Das <taniya.das@oss.qualcomm.com>
In-Reply-To: <20261127-usb-pcie-gdsc-suspend-v1-4-485a08ffdc6f@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=Y7xtIReN c=1 sm=1 tr=0 ts=6b0fc9b5 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=KJZPgLzwd5gOjotcJNsA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-GUID: -a9AkOOWhfP_05aAa1yMXCPvBwpFpo0w
X-Proofpoint-ORIG-GUID: -a9AkOOWhfP_05aAa1yMXCPvBwpFpo0w
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAyOSBTYWx0ZWRfX6He7I+u+a4Z/
 uC+gijc2wxWX/9NNk3i9mb5KNBSqX5WzdHbMrMYOqK5vV+EFCnEIMvq2RZtTTas5qva5RmNyyB9
 a/t4GZE1OBZUoZ4dR4OBMOr1/lUX/cc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAyOSBTYWx0ZWRfX2o2ydFXCjLeK
 v+hLmhyJWlj+Evcs1nC9fOVNzox7FqIyOuKRefrRGVP1ub96VcvO7t16WupH9CVww90AJgPgJ8Y
 A45BD3iZ9jTo7ekoTLMcVXLOdLBR+Uhunzb2HdFOv6LtNFfEnOLQNKzhn52GsWREyhy2L3Ifw19
 9XvMWYd3hXGkQDmgg+fsFtx1oKERjgN8czbjuDeSgbZoK2F1i8UeSyfy9xz/6jRpJBShSaiyAAq
 PCtQnMjanPgoYn0MC2a8ThwXTBmKhMZLvc0wfs1nDNzLcgiMwMSIJc0Vtp+oOmyDYo4rWO6m2e6
 +82Al4crpcRaDfn+p8+46cuiluWQbIB+ZIWpZjc6x+3X65r9oe3JQvCzz5CzH23kpFilOSIyl59
 jBJR7Ckj0YytJcNF8N/3Xhvzy4gLvBMvHp2Nx7742jm9hROP9IfWlYsa7BzeyGyXgmDh4z8ykO4
 nLj/9sLg3Ob6c1rOurQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 malwarescore=0 clxscore=1011 spamscore=0
 phishscore=0 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020029
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_233310_504227_D065AFDC 
X-CRM114-Status: GOOD (  11.12  )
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



On 11/27/2026 12:27 AM, Jagadeesh Kona wrote:
> Register gdsc_set_hw_stay_on as set_hwmode_dev callback for USB & PCIe
> GDSCs to allow the USB & PCIe consumer drivers to keep the GDSC ON based on
> the requirement in USB host mode and PCIe non-D3 cold usecases.
> 
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
> ---
>  drivers/clk/qcom/gcc-shikra.c | 3 +++
>  1 file changed, 3 insertions(+)

Reviewed-by: Taniya Das <taniya.das@oss.qualcomm.com>

-- 
Thanks,
Taniya Das


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy

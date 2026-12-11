Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BB30606A334
	for <linux-phy@archiver.kernel.org>; Fri, 11 Dec 2026 12:59:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NLsyQiQK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tm7wFTvp;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bGkvjabQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=sAewPKB9zzYqKz9HwNgjzRMv5/Ijqxf6u95EdeWeL0U=; b=NLsyQiQKktQKsq+s7q0k9wJxom
	xNexcx1+dg614paFGWzKaWa6flhsmxR2bbqhWwpWuXwC2xd3npl8oyLsLmweqd+MIyK0G9ST5h7io
	DB10yw1xgxfhb2KRgwz9mcyCzSxjBZd8ENKmO140D+pVGLoIAj+0hZS/dToVpnNb3RFkkHAkZwIGR
	V3o+1EmlI5tYgvCOaas4VhOpLbnGV67IR0syeOJLXt1wmXLyrMIJijJfsm4cJta44zhovRk57U0ff
	cxEjJeFud9W4QFmEhi3NZ8Do+Ke20J8SDwy2TsI1gbGCtK7fTcKZdHKUffSdhdG2aE4e8ceIj+Xwh
	nc1GdqzA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc0DE-00000000kpU-3BmN;
	Fri, 11 Dec 2026 12:59:00 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc0DC-00000000kp6-2AWk
	for linux-phy@lists.infradead.org;
	Fri, 11 Dec 2026 12:58:59 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p7h5130775
	for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 12:58:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RW1d+8Y2G3lohySXRh4CB4lYYCXf51M/4G4/oCCzuAs=; b=Tm7wFTvpGpBben8q
	bNfzRDQ+4+9K2WCsLWHBUxUj5gT8C4bmTOffBKsAA6EKU5+HAWaPD9WSseS3uCF8
	pOdWVLmVHF5LiZgs8xERUKlCAdQ5WB4t6BMLQt6b699eJ6M7DKr+r4O1INxlRkbp
	Gng03dyUNQiMKDyMd/qg95/hXsvYOQN8RPDqtciNC9f71KUvCZD1x2s5albxfaIt
	ds17HHQd7S8yT3kdIE7eaMGGxDyvAlz08ZiWjalaXqdWh2tH99jjXLQShUNsd8wY
	Jl85rd+mhsuwuXtc4lFJ29HakO2OCv+VTA1KYffJNvEu0ygC2gNCEoyfePATXnOg
	nY9+Gw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt8haxc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 12:58:58 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5476f5bd009so3367851cf.3
        for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 04:58:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796993937; x=1797598737; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RW1d+8Y2G3lohySXRh4CB4lYYCXf51M/4G4/oCCzuAs=;
        b=bGkvjabQgA+Rg4d30tfCZrL+ghiz0agHCTYv1emyEV1cNmHKyQXAhMGLYjmiVY/njg
         xi9bLLLxSJghcYFUrPVf1B6iAwzMk7IXQpkhuy+LcfTujq7FewFFcKqkFeG2n6wPlaU+
         HJ+8N1E50zgG1zD0Gveyykh3QRtY48e8XenEHh2wVMcIuvlC8B+8wlLwLGsDULw5+3K6
         2mR6DXyE8zQkv5Y6PD6CXFGWfuEFVB5odfuwUusrB9ncbBtgeNcnSXGcFPgG2fMTFDeD
         gWUT1uXUnGjRvGK6PnsacXkDlC1BDR0bbbH51xqYEZSYDKgqFc7mCqxmfIsLAV9Vyq0C
         JB5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796993937; x=1797598737;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RW1d+8Y2G3lohySXRh4CB4lYYCXf51M/4G4/oCCzuAs=;
        b=jFeIwhg3gWwgdFzJHqb88d3Q7vv9+NJNNM6ZsvdEQtEnqzwOjz1HH/Y9uT4b6RG0Cb
         YkOyfIp9hiWHiHTRmBMxdm4/MTbxSoR8CFKijIMEqZrLONHE0XiG4dZ7GuCH++hPKnZq
         MQWjirEMaBzTCcE2uXSLpIxcT47wU6LvdkB6sGnLg8dk8sUj1fs20exooS+AChXH3UwP
         +5DDKemt9d4UCCYj3h5cVOUD60PV5jp1nrlSO1HTA4HE8Pok6ucl6FKMzP/8gbHA6nDO
         J6Yvu2Zs970VLyjLWK6+7fQ2eNDLXen8POQYAUbDrV4Ws4cwE4fuiy/fVL86zvaOUgiS
         0WSQ==
X-Forwarded-Encrypted: i=1; AL+hErHcORfkVnbu3aEb1qqesNnsyAizqUf9EaQn+3RyLCaBWuML8IyRw7Xx52nwgArmlPIFirqYurGAKZ0=@lists.infradead.org
X-Gm-Message-State: APuU4Z+e9LnCFg8HM+tfsxLCeaNKMoaAoKoK2KKbMMpLy3419i8y4+p4
	y9L4tl1OGpHbYUyO0jrSFsCQXUMtyU0TEeFZJO3EURYNRDWF6seMeBTCpbS3Wl5x9XG33ATHOqt
	3Q9cHzTbeqCLTM6Z/g4abNaDiPkxq6OcXy7+q6ySMCVCnYmHv3XwdTPyfP8wdHBrJNiKO
X-Gm-Gg: AZFdTZeB0uWw7Dx6ci9L5tFomRbpuRtFa3S7P2jbsFD18R3Lf54UX1E3nXhPqBHDyiN
	EVozt0HxTa9QYIAVpkJLyFOliMWDR4xj7XbwtYxYRbLPpAcwSH0KVS10EMCwxNV0NCu8yT1qNTF
	SFVj0uxD/jDikviziPjwH1/Uk2cUMdIU2EAOzhLX3eihcnnK7r0Ozn4UoJLpqlCZO7KF0LKf+K0
	m2xGLfl3gmcAdyX+m37YZwvZTpKCk5zCfAb4uDBPunqzzCh3e/t3d0TTIOyIEGmh/bISoSupxeO
	Qqsmr7b5JY9Br1827M7lQI6YimFvFHKsdzxoAgUSlwf/vavS4vQ/JzYDvSZgCiEfHuSRCGmIhut
	ke2qNRuc635DiAA9tLXZw9J9ZId8dYBugit7Lcxj5Zxv6Nub9Nya6b7ulM1fR0J1AEOO/Jhs=
X-Received: by 2002:a05:622a:9d8:10b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55e9fc49057mr14878161cf.1.1796993937048;
        Fri, 11 Dec 2026 04:58:57 -0800 (PST)
X-Received: by 2002:a05:622a:9d8:10b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55e9fc49057mr14877791cf.1.1796993936442;
        Fri, 11 Dec 2026 04:58:56 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0bbff8csm77800266b.67.2026.12.11.04.58.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 04:58:55 -0800 (PST)
Message-ID: <29a3f090-14e5-4018-bb3e-2256d3e8fb5c@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 13:58:51 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/9] clk: qcom: gcc-glymur: Register set_hwmode_dev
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
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-pci@vger.kernel.org, Ulf Hansson <ulfh@kernel.org>
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
 <20261208-usb-pcie-gdsc-suspend-v2-2-9d9ef2e48434@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-2-9d9ef2e48434@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX21hoywQhiV0y
 WaeukOAShUtY22cdVXq1dxSlrhDO4kUZnUo74jyrBECTJ+ssHcmPJp9yBf9IYzujXzXYQCe322Y
 JI3ovAgoF1an7xV+KJgwp07a5RZyKwI8WhxR4IDbEuWfvor8P6brm5q/BdpDQFg1l/6U5aATclZ
 C8oPxh7X6B+4CWnrzhAg4dZNm91QOOcTE/O8BdDGrSTMNYr6Da3zShhxYfpeLXJg8ZBCCDPCrNz
 cYpgT8JhcVxZ0IdNfvX4SgY0MGXi2f8uHzjk/K4+/el/OMQQhj/QWeE20oxQB5XkslH6c7jej1M
 p4C2pqWJx7SotQ7LqZrAUXQkwCl993VkSKXQtcqIncnnhWEh0Yxk3DMI6PE97yTQ9RSqktDgrq+
 ezAnYqqNevsG9jdPPB3Z4hltMvBMR5jih2KRUw3jxcnAh0/puKgc/KW0KQjLR3nO+gfd0ToLnGx
 9TnaQOIrovZ3UMRsFBA==
X-Proofpoint-ORIG-GUID: uNDPJQ7KqJ-95xtiHZaC_g9j-k5YLSDI
X-Proofpoint-GUID: uNDPJQ7KqJ-95xtiHZaC_g9j-k5YLSDI
X-Authority-Analysis: v=2.4 cv=LfOpeTfi c=1 sm=1 tr=0 ts=6b1bf392 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=0_xSzOOGBmS0dUOJiU8A:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX9cTBo60l3vTQ
 xfRtzIeUWI7rq5g3A8LIz4yiC+Ryongvv2ImjPmncxHAkxg3NKbS5SmR0GrjB1ZvmcklQIh8bXz
 314ILv6dy6rTh/uIf3cxbwWCtIAUffY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 spamscore=0 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110051
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_045858_574150_350061F0 
X-CRM114-Status: GOOD (  13.33  )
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
X-Spam-Status: No, score=-11.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/8/26 4:45 AM, Jagadeesh Kona wrote:
> Register gdsc_set_hw_stay_on as set_hwmode_dev callback for USB & PCIe
> GDSCs to allow the USB & PCIe consumer drivers to keep the GDSC ON based on
> the requirement in USB host mode and PCIe non-D3 cold usecases. Also drop
> the PWRSTS_RET_ON flag for USB GDSC's.
> 
> Reviewed-by: Taniya Das <taniya.das@oss.qualcomm.com>
> Reviewed-by: Ulf Hansson <ulfh@kernel.org>
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
> ---

Please fix this for all affected SoCs, perhaps at once

I believe this concerns the GDSCs that are in front of any
autonomous-mode-capable QMP PHYs (which is not necessarily
separate from the associated controller GDSC on all,
particularly older platforms) - so perhaps MSM8994 and
anything newer (or 20nm and lower), it seems

It also seems like the UFS PHY has a similar low-power mode
("hibernate", perhaps the same hibern8 that the UFS driver
refers to?), although 14nm docs claim that anything that's
not msm8996 should be able to retain state just fine as they
hang off of MX..

I think the story rhymes for all PCIe PHYs that can do L1ss

I'm not sure about the tunneled ports and I think USB4 GDSCs
aren't covered by this usecase

Konrad

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy

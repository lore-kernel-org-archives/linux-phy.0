Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DC02606A31A
	for <linux-phy@archiver.kernel.org>; Fri, 25 Dec 2026 20:07:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=t5LrqbRo;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KBq1p88q;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M1cpknrH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JLX0x5yv/miolXaswBtbLcl/nAmjv3QNMfkXpn/P0yY=; b=t5LrqbRoopVdNR2SNHvz9p+uAb
	KHki1RGIeU4pTnqttXrwrWcoygK4ykir4D6xOU2TvzDOQyVadkhedw7eZziBEYa2+rGNGIgPKc/3w
	5dawxLpRA4GnyNjWoJTv6lfkqM0WpbEjtHLIxq+ywd264GTQSm4VSvNnRMdp/tZN3x7DIY3fkWTSb
	s5FhmsfLd2fheIYLefdE9PwVWpBYlo884Rylf+EFTFKhZrIuhnU4pQhcH+g0Z+0+ZlzzSZo4TpwTP
	4VlYRxW+DwmsuZ6QaTQRP/EirRq6O5SHoUQjmhVIV1pQwlNOlJAW9cKz+BVx0Z6AdPlc67lTU8QMo
	89G7E7DA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhBZw-0000000Gja2-3Tdl;
	Fri, 25 Dec 2026 20:07:52 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhBZt-0000000GjZf-2t0P
	for linux-phy@lists.infradead.org;
	Fri, 25 Dec 2026 20:07:51 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BPK16iU289091
	for <linux-phy@lists.infradead.org>; Fri, 25 Dec 2026 20:07:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	D25DQ5v4sWMC/ZbjQrrsW84tS+XoEeJ+J6hzAk5h1/k=; b=KBq1p88qy5Ai2kfw
	2XTN6/OmwmyD+BIeC2NL8r5QvpLAlFwp1/a2GSM9HuQf68xzwYLPL+zfLah5Vd/R
	uDb2dPffGkp+M4YOpm8S4naSeSDThK1M/b0V15XpLBWejQeGix6xwnfbK+dAfaVJ
	Vn3aKcwHZjFRekNLjhOd+QYyFyT/rImUuph6MbYYwG4Z4dqjwaCvdCXT1T8VWZi5
	1FhOmQYtXTTXvb9X60fk7Z5cCjMzdgDEVgebaVcbhg6Mt2Q6ZZszAw89XWu44gY9
	H73wXa0gTblZPszaDEM+/4s++jBJdpuf8PDVA6sLCFcD7z3PT3ubJPgaLrvEY+qd
	V0FXyg==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js9g02hjr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Fri, 25 Dec 2026 20:07:48 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e273be9b1aso3414001b3a.0
        for <linux-phy@lists.infradead.org>; Fri, 25 Dec 2026 12:07:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798229267; x=1798834067; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D25DQ5v4sWMC/ZbjQrrsW84tS+XoEeJ+J6hzAk5h1/k=;
        b=M1cpknrHXfZF5dYmCfqgH/dPaybO79RU5XC0HjVKn1Xa1IR5YaDN+gUgV92T+5M1bQ
         p5eXKsFToPKnwG2Al4Wq/QnD0aoG5Th+BQvH6KpoD+z2lxFls10P09AND0nXayUOeapc
         /UZ3FhD9DAfX02BxDT2X4HsaUIBdXLif06KemGprI+i7vWG8xlQClvrmo9RenFjbjxO6
         P52IIaIy9VdC5zbiPw3sTj4GHxW2YcFt8XDFNY1TMp0zxPzuZEyLDK3uM84bmdQwLUPR
         O5sMDZmRGDnpfAih+l/CqqYDJjYQdecM4PDUNRXiNqczOWpmUQbiKUN80QSYUdjOO/OE
         /LMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798229267; x=1798834067;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D25DQ5v4sWMC/ZbjQrrsW84tS+XoEeJ+J6hzAk5h1/k=;
        b=Gt0ZvIkHMbcw9SbVN3tDgR+8mSWJWm+pAV/f31h+MpYmg8umO2VqQ8e+4CR9e8eS7Q
         W2v3bAWCU9WEUh592aOWWass30sTyY9jeK2BZztsoNY4aa1qXR44rC+CfUM22lFtRmfV
         6mNA1ANZYADRxmPnxXX6R9JE4BG+TqRmlnm7uZqtTutNsqM8soFp40clrRrmFjCRVLNH
         hwLoahBaqWRns1xN54bHgW1ea1NsLC6lRMzjEjBUHTHKeB0F/JXp5JR5MLoNxk/jWFMk
         iGvDn+SqcG2UcBxBhs7GPbUk5w7fUP2jMjR0NP5b5O2ctVLiY/iBtNSF8DqiakPCHSey
         KR6A==
X-Forwarded-Encrypted: i=1; AL+hErGp1pw3gZjmAQJSi3uwU5kt3nVWPcU/WXOhm38GMT/+M4DD+kAXGEwrFpmnghxcYA9tlMzYUDCI798=@lists.infradead.org
X-Gm-Message-State: AB4q+uG/UM4c/UXfpwuNQoT8YqiW0MX1lmxSMmCP9f5HAkKNKzUPLrxg
	re9SLmZrPhb3CH5gD3XPmdMRDwQsKREm2Vz+QlnGN8bf0zYfNXloTKfwIVFArsuyKkAksgWVOae
	TMTSH2O+Fj2H0lJB4S8G1YspUCccX6trfx9cY1lmIkIopm+Dg7m9zFmBrSwMNIn99YRyK
X-Gm-Gg: AZFdTZejv8byQlXY1lJEXndmTRlr3Yy8QuIx1jySh6oO/oWH53P/G8I+5mKRf62wRRi
	2AlVced0e7lSsEMxRDNpdKlvVKSOqq+YQoYizvV7yHjXjZnTsJCTLlPqE+9Xl9OvDqt5+tvS2MC
	rvjrp8Vd5sHkwJmZTTVIIyuzpHhjyh9YZZf7JJIB7KSC71ZfPTV6avTOcFmFze046NTxg2Qlnhn
	VQNPRINQI9qDNgYYOOJQ8uu3KQWTRGZZdi69I/A/q+xUq+JSre75sm15+8d25Tx5C0nRes81xRy
	85qDmDkOCHGX9VpxPixgGDJO7+sKgJgkann4oSUBJFoz+n72EGRFxM0k/b0JSMD/+8+4koT0jJh
	mnIqljiHk5LxkOZaYz5vi6Oc6ySqiYsURQw6BrhRwgTmu8FbKas2UvNVFArVolrtLtyFpUMzPhC
	dWgsJaSp99t0ESoG0RJYgim55aJBAkcJKlGgNa2PZ3l/ZNd34uWpQ=
X-Received: by 2002:a17:90b:1b02:b0:3b5:dd3e:9299 with SMTP id 98e67ed59e1d1-3bbbb443274mr7460887a91.10.1798229267024;
        Fri, 25 Dec 2026 12:07:47 -0800 (PST)
X-Received: by 2002:a17:90b:1b02:b0:3b5:dd3e:9299 with SMTP id 98e67ed59e1d1-3bbbb443274mr7460866a91.10.1798229266549;
        Fri, 25 Dec 2026 12:07:46 -0800 (PST)
Received: from ?IPV6:2401:4900:88f6:17a8:9108:4bbd:966:445a? ([2401:4900:88f6:17a8:9108:4bbd:966:445a])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9edd7ac03sm17206508a91.1.2026.12.25.12.07.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 25 Dec 2026 12:07:46 -0800 (PST)
Message-ID: <69ada3d3-ef3d-4633-a417-30bbd7314a73@oss.qualcomm.com>
Date: Sat, 26 Dec 2026 01:37:38 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/9] clk: qcom: gcc-glymur: Register set_hwmode_dev
 callback for USB, PCIe GDSCs
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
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
 <29a3f090-14e5-4018-bb3e-2256d3e8fb5c@oss.qualcomm.com>
Content-Language: en-US
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
In-Reply-To: <29a3f090-14e5-4018-bb3e-2256d3e8fb5c@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA4MCBTYWx0ZWRfX4b+DKnkQV6J/
 aqu9XohkLGMidpc0OsLep/nlNRAiab80i+yQDr/+vc8p+a5Bnzqyh18dCe9HD5XHgtjsz53290C
 Wf+NO1vDeI4VYxBkXhk03B0cv33kbVWGAwvZwQCs0ayzTKy9RhAxiIu8/iA6laB2F0NH46r5l7O
 N+kYyKTTrexowE0rEZd6kPtL9jct7VSWEXwqG/rL5Y9FOpagGqtY1auv0W4Ep4TWnIbdyOQJgbf
 SSMAmaOmq7AskWVPfAGZDk18H7VZQaIjTxDzEWKuDA9p7tFiD4fr9gHYn4SsqyVek1BmcofzBZN
 totikaG1NHKPJHa/1Ic2PtJLmMNRv/rZjAJcDFu34qmoy/oKX4SblT3qlkrBFhWOPQ8X73TXQSj
 l7qGitFdGLt1G4T67lP8MGERASDJsM6PAxLzQXf0JPItk2X8eCQaDEdxEFRXgd3bStbow4l+uOo
 MFEuV+QNMRCCy6gj3wg==
X-Proofpoint-GUID: 4JtBHSLbn2wSOTMTPr7_vPGVk8PEQYIR
X-Proofpoint-ORIG-GUID: 4JtBHSLbn2wSOTMTPr7_vPGVk8PEQYIR
X-Authority-Analysis: v=2.4 cv=E7ZYNqdl c=1 sm=1 tr=0 ts=6b2ecd14 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=CuXeBNVtSJWaSE-dq1kA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA4MCBTYWx0ZWRfX7CgJa8LsUAS5
 pGTyY8B04Jxxl2w2uQ8CgkJdi8kBFdbuyQyvfaivWgj1jnS13UwxERN8admU2L9B2P5C7chPTxN
 VQw3QwBWHB75kf5UmIf4ftz9vW05iDk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_06,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 bulkscore=0 adultscore=0 malwarescore=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250080
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_120749_877103_E7CB17C8 
X-CRM114-Status: GOOD (  19.79  )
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/11/2026 6:28 PM, Konrad Dybcio wrote:
> On 12/8/26 4:45 AM, Jagadeesh Kona wrote:
>> Register gdsc_set_hw_stay_on as set_hwmode_dev callback for USB & PCIe
>> GDSCs to allow the USB & PCIe consumer drivers to keep the GDSC ON based on
>> the requirement in USB host mode and PCIe non-D3 cold usecases. Also drop
>> the PWRSTS_RET_ON flag for USB GDSC's.
>>
>> Reviewed-by: Taniya Das <taniya.das@oss.qualcomm.com>
>> Reviewed-by: Ulf Hansson <ulfh@kernel.org>
>> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
>> ---
> 
> Please fix this for all affected SoCs, perhaps at once
> 
> I believe this concerns the GDSCs that are in front of any
> autonomous-mode-capable QMP PHYs (which is not necessarily
> separate from the associated controller GDSC on all,
> particularly older platforms) - so perhaps MSM8994 and
> anything newer (or 20nm and lower), it seems
> 
> It also seems like the UFS PHY has a similar low-power mode
> ("hibernate", perhaps the same hibern8 that the UFS driver
> refers to?), although 14nm docs claim that anything that's
> not msm8996 should be able to retain state just fine as they
> hang off of MX..
> 
> I think the story rhymes for all PCIe PHYs that can do L1ss
> 
> I'm not sure about the tunneled ports and I think USB4 GDSCs
> aren't covered by this usecase


Thanks Konrad for your review.

I agree that we should cover the other affected SoCs as well. I will
evaluate the GDSCs requiring this support across other SoCs and address
them in a separate follow-up series once the current changes are merged.

Thanks,
Jagadeesh

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy

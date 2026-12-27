Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93D40606A31A
	for <linux-phy@archiver.kernel.org>; Sun, 27 Dec 2026 13:11:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oTKGg72T;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xv1WGDCl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/LRAOPrw3j88pbPR5ir0DHMXcQor1M8d1X/xuNueUCM=; b=oTKGg72TN3wDLeOC5iYCX9uLwA
	jx6ahgPa0DsDzSQ63DIiXmjiW25pD2Pm0PSQ9HbAHKZShUoORGRJC+/YliFkPOY4h2lNtHVcd1nJx
	/BJxsPXFHoWjyCauEdDiXY20qiYqyP7ktq352R0tbqBS8945f9T4WOkfWwM5WMD993EVDoX1VP7cN
	PnL7Tr1MPErAkRyMWDBbHKNk1CJKicLJ+kTmCObvZme5TEvskygIIvcupoJ7ogwZWFg89676wyXye
	SLqwu3QPHNf/HyyRbCA64lbWcHuuZcrzIaVEBe/k//du8EpPWvPb7yp1fKnOPdAgVpmGFu2/fauWo
	dX5o143A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xho1w-00000000fi4-3Nso;
	Sun, 27 Dec 2026 13:11:20 +0000
Received: from mail-dy1-x132c.google.com ([2607:f8b0:4864:20::132c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xho1u-00000000fhj-0uUJ
	for linux-phy@lists.infradead.org;
	Sun, 27 Dec 2026 13:11:19 +0000
Received: by mail-dy1-x132c.google.com with SMTP id 5a478bee46e88-38a456f1491so305472eec.1
        for <linux-phy@lists.infradead.org>; Sun, 27 Dec 2026 05:11:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798377077; x=1798981877; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iBXrBJvb8eCzk4krhfVFeto2wTx42JpbOfzb5ALyoTM=;
        b=Xv1WGDCleGqbGErZuJN3J6w7xgAtZI1V3ChDSt6n9e8+COeIDNsUfa9jK0cvV7CpQz
         7x/RA5MTk6SU9WQLt8cX0HziC4+KvGPQRAM7j279sMWUOpTb7j7K9spUv1hZtGNzEGde
         Bunbyu1s3k7ycIL/0roBE9LIQLPXoX7LjIi9FuBospwPdNGfFQvTNwB67Yg1ZpX7Fq4i
         u4Ne7NYKz4TU8PsyOEI8+BEugM/y0aaK1hD4bJBaWFj0p9HeLKTP//rTcbCcEYFx1mIn
         yzPVOm+mAnQrHwfDDC2hoBZ4a3IdbnfxI5OBOoFuCvzcv9J9rppiw6qAYeBVALvn7x8L
         4FOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798377077; x=1798981877;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iBXrBJvb8eCzk4krhfVFeto2wTx42JpbOfzb5ALyoTM=;
        b=yiDbUmj0hn7ruOxtEBFfVCoI0csD94itzrZiRX1FICFYxizSkOAOTcIHxXEsutmKcq
         QsAMctT1HfjSFGdgM7a1mEnFeWv7oBodphxcY647O5EP/KrJtox9WDcyrifxeEUr1jta
         M3i8geNZ3QWpj/a4kVgX569AubIA94Dst88loh0CYhMPQ7B2DzYA3IW8hR4xQ072t34S
         MEPxvnguMYjmFtkucvR+bA2zRhPyE9xONYppd5J6ktmV24E86gL8IOYEIUyCSCdHVbIE
         mB3wpQzz0+kaCanCVA9Jm8XwSH6kUIcZ4xT3HNTWsGtu5ylWwXvktUBFXbizy9zwmrfz
         xASw==
X-Forwarded-Encrypted: i=1; AL+hErEHf0ILRSJ5hu7cthIulLZu0s+ZO6YeSGfIacYAQ3/S8wZU65ZOfk8IwjafEi31vUVIRh7FStMRvic=@lists.infradead.org
X-Gm-Message-State: AB4q+uHHgaZK9GXw1noros8C5irID2PuozgPxtOHG3QArAIu+nB20qb8
	1OemefTzEmstaqhQGeAvnS7QkIq9g4igVQWiH3UxgmmpMDLSgPrqfUFX
X-Gm-Gg: AZFdTZezUicRuQAhEBU5ZzsX6PIoKNV6NlizDOgUBZMcde5wxGY73xqrNV3+RHR7wJc
	9mnQfcB4CJqLrj6eG5ch26zLj7dHoNiLdXvttGRvpEWqw95AbjRve0HDAOYEJYq8sRGpFAog0Td
	9/2VRYMuN9ZP6Xf9AFZRne75MUzjcanphHWkF/FYCVDM/X4ZH0hT0lqBfao/GDwqm+ix5YdlgWi
	nPD8puBI67qWWyXerehj23LniVE5uazBcq5yseXTxhaEH++nBnKoXbBPUMWn2KymOSpQ3ubasKz
	F+YhjhgpwEE6NQU05SvPNTxOgZcGRt6lZfF97yTsxSFcQj2HIjqFE1syJipcxmckQpQ1krF3Pv3
	n+GDURD+GuOG2BCUxTbaZPqjdXgnBP8eeKgZiCeUsmUy9fp/g3gKdi2YKE13hg3jv36/TSwaqt8
	A1TvHNM6vibpqCDptDN97yJG8rhGv5qJVUqeSxYTdWO54Ciskxdul8WSPv8HdtwuE/TTcIibQ1j
	DKIU9QmrFQLJBlocOgE/jwDo4wa4UFeEfx+6wRniCTLTO5pQRp7GYKwZI3dqwgW8dvlp/0MX9zF
	KOdtzexAZwWhFyd3dIs8/qT0JmpuJVRoQthhJVLI00EiMnO2wnW1iVwwVbIlvzTudW6kKuU0wlC
	m/slrnIUYiPAM9X6bbZDdGOon1C28ZFEhC5aUk0A1//s850JtAEklwEW7z9rCvKXfNic6zKa8TY
	H6TS1j3NAssw==
X-Received: by 2002:a05:7300:507:b0:38a:cbdb:3693 with SMTP id 5a478bee46e88-38b277f5350mr27299774eec.27.1798377076972;
        Sun, 27 Dec 2026 05:11:16 -0800 (PST)
Received: from rahuls-x2elite ([117.250.205.36])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1d542840sm34353898eec.20.2026.12.27.05.11.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 05:11:16 -0800 (PST)
From: Rahul Pon <theflyingrahul@gmail.com>
To: Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Christian Cortner <ccortner@gmail.com>,
	Burke Cates <burke.cates@gmail.com>,
	Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>,
	linux-phy@lists.infradead.org,
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH v2 2/2] phy: qcom: edp: update v8 power-on programming sequence
Date: Sun, 27 Dec 2026 18:41:11 +0530
Message-ID: <20261227131111.277-1-theflyingrahul@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261207-glymur-edp-phy-v2-2-8248f71f56d2@oss.qualcomm.com>
References: <20261207-glymur-edp-phy-v2-0-8248f71f56d2@oss.qualcomm.com> <20261207-glymur-edp-phy-v2-2-8248f71f56d2@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261227_051118_365596_7BB66438 
X-CRM114-Status: UNSURE (   8.13  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: 1.2 (+)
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 07 Dec 2026, Bjorn Andersson wrote:
> While the introduction of the v8 programming sequence brought functional
> eDP support for the 4-lane 8.1Gbps case, it doesn't entirely match the
> documented sequences from the programming guide. Further 5.4Gbps,
> 2.7Gbps and 1.62Gbps, and 2-lane support are both incorrect and
> non-functional.

I tested both patches on an HP OmniBook 5 16-bf1xxx (Mahua, X2E84100) on
next-20261221. Its panel, a Samsung ATNA60KJ02, is limited to 2 lanes at
2.7 Gb/s, and comes up at 1920x1200.

Without the new sequence the PLL did not lock on this laptop: power-on
failed with -110 at 2.7 and at 1.62 Gb/s (on a 7.3-rc2 based qcom-next).

For both patches:

Tested-by: Rahul Pon <theflyingrahul@gmail.com> # HP OmniBook 5 16 (Mahua), 2 lanes at 2.7 Gb/s

Thanks,
Rahul

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy

Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF05A606A68B
	for <linux-phy@archiver.kernel.org>; Thu, 10 Dec 2026 14:48:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=P7Rmi8jA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DVsZgD1G
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Nf+1vB4W2pnj/Ire6ir2GLfYm6Ik6DVxp9uKkKtxmuA=; b=P7Rmi8jAFQQLtkdBOlEi7yUJKQ
	9Qxdg6lQl4zT3kT2V5CI4KucEiNZ8aG/a13q3V++hIBXGEAC2OQnkWFnAHNufiD3ybB+DT22NKbUm
	u3hMSS862POzb/icotUt2D26UVKdSMjNwpHnd2Zj5TirqjAwQHp+Lqj2o2pHoje7qHD3jnPSFbkBx
	4886RYMmg3S/kSe25jLa+hELmbne57IdZlXH4/hRl5yTdzGymIe42kqNrne+00vtn3/4BkowmACEC
	6QDukmw7rJpE9MJkfwl1cgqLLxJ5ixr7yq9GMi/fgCw/7LmDVzuclMri6Ln5sMa0dUpjRv72ZqNfT
	MWDabvSQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfRF-0000000FaAh-2hgH;
	Thu, 10 Dec 2026 14:48:05 +0000
Received: from mail-wm1-x335.google.com ([2a00:1450:4864:20::335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfRB-0000000Fa8n-0bnB
	for linux-phy@lists.infradead.org;
	Thu, 10 Dec 2026 14:48:04 +0000
Received: by mail-wm1-x335.google.com with SMTP id 5b1f17b1804b1-4bc1cb35093so5377005e9.0
        for <linux-phy@lists.infradead.org>; Thu, 10 Dec 2026 06:48:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796914078; x=1797518878; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aLvEzEloJW2QKCtcBhRLCEQwE+2vtNOs+XHi7nEUQ+4=;
        b=DVsZgD1G3RYVCHvz6jqkp4ivNPE2Nvwezv3xxSupxIgkKh5sVKlLjTy5vmuafSaIy5
         lqvl3oU+Mb3hc3q/vhQwt1KIfWr2Nufv0rw3VwILS0Y0r/rtRNwCOFknagNdqkYJHb0o
         DU4RBp+CoIwCcekJYYXiARFqPh+uwwUPyW7j6ebvP4KM/JrwQQmnAZh2DFmsxCYB2+iX
         7QVXLHkOiVq+5MtV667Y+FY+KJYY2ZVcHBfHWIJbJOsQIEdohx3W+jRGHXCvxX0c6Tpk
         /yShZKeZYkTv2sN6XEqkW+jymwztGgJPzWSHhWQT+8p4RAjQJYS+AenHvqBSZDfuiqhd
         hKSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914078; x=1797518878;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aLvEzEloJW2QKCtcBhRLCEQwE+2vtNOs+XHi7nEUQ+4=;
        b=GqV/y1lnFDImEiJq09szrYyWEgW2rsw3DLp3W3cDcgYF9arcdCydLoy5XA+qi5Z6l1
         t1xFC5jlKq7EACHV3a0PQpZG1UQSw8pte8yca3a20GUkrEVMLXnor83+NhetXgmIgLdt
         VcsRM01YQGqLYlFaYHiI/FfMhvS7N6vvdSJpq7J5GkHVAcClQDFuGU9VeLK2K+gRl+WY
         7E1xEF6X7dncAEQUrxiKZ2wQUgN0/kB7SR/4tjDbkeaJbi2UgOGIONCAe/pQLmHYVmFT
         0Hp3kruAsj78g6CgxqtUwnH2vUrdwds6ktLPk3lsbUCMq1sTcCP68E4u9DmZTAcEViEY
         t67A==
X-Forwarded-Encrypted: i=1; AL+hErETlacZPs+AEhzTXb28oJZZ6U/VrOC6p1YT6/S/BHtLAvcgfRN0PMqpWtZcJj4ts3NoWEnLeUf0Tyw=@lists.infradead.org
X-Gm-Message-State: APuU4Z+MxY/O5b+xaWnRVgm9kqmhtOO9jZI+Fj1bVJmKgDsS4DOMXkIQ
	Dat3hv3D63jtwsstdeYKQxPfF0LOILH2pG63lXuKQjph7wHGXD2Fy35O
X-Gm-Gg: AZFdTZfgyh3FNvxpxDvmZptNvE6trvEmurL2FF6kjWlhVPxeQxBlbya30FCZ+eNKduo
	0DxKYPfhW2x/f29JQttwqxIeza4gDhU61ePB5izVt9qxXz6RZ27TNR+sSTcp7ehzkpFjxBsCftY
	HmqR7gzJiZn/xb/9dulZnfTBuxWDsH66OwiaSMi8/UFcQrFwT4nJ7YhifSjVeT+ZzWnXV5Z///H
	5Ci4IksSdGr4dSdi+uA0mD7F7X7UOvsS2/b0a4milp7lnUdMSSvoV7bgdSLRulZa+VFrJhLS1DL
	xQACuVL6EuyVl6r7XsMDI3SyVKbQwxI2s4OKj44NwfQMaLK3DKEiqQ6SjNyo/XPE6MbSSZORHZW
	kxz9PQVVFy4cDjoWFlqrWc7O+sq8r2Yr09SCVF7bsPT6R0rAhIdbWq+mfHmDC/zFr5hv2He2+GD
	5QZnsDeo2jaSmHjoODYFt2024pMPCqwKIsJxT+qSYBJHOzmbUp8PMdKgJpmfNeqKR/yk9rXqYuk
	sefAcsxL2wkDf5P6M11P7JfTjeua9aafDcp1K9Y6Vvf8QapfRVYIEdeO8wGLBQnB+29Q0jgkk1h
	hDhnFrY3Hug7cBIKgwtB0GgfM51EndKSe39cIP1hwG40zZUj/Vu6+2OrZuQ+IQ8=
X-Received: by 2002:a05:600c:c108:b0:4bc:2434:ccba with SMTP id 5b1f17b1804b1-4bc2434d488mr14909235e9.5.1796914078321;
        Thu, 10 Dec 2026 06:47:58 -0800 (PST)
Received: from flare5 ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a02585dsm66405405e9.11.2026.12.10.06.47.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:47:57 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Radu Rendec <radu@rendec.net>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
	Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-crypto@vger.kernel.org,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	olteanv@gmail.com
Subject: Re: [PATCH v5 10/10] arm64: dts: qcom: Add Samsung Galaxy XR
Date: Thu, 10 Dec 2026 14:47:07 +0000
Message-ID: <20261210144707.3847891-1-lightofmysoul@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-261308@kernel.org>
References: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com> <20261210-halliday-dts-v5-10-43cdd5b695dd@gmail.com> <sashiko-outbox-261308@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_064801_189917_D8D0EFC4 
X-CRM114-Status: UNSURE (   6.29  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 02:34:58PM +0000, sashiko-bot@kernel.org wrote:
> - [Low] arm64: dts: qcom: invalid chassis-type value headset for
>   dt-schema 2024.4

"headset" is in dt-schema main, it was added after the v2026.09 release:
https://github.com/devicetree-org/dt-schema/commit/bcb597bbb0c988b490fdd6ed08d023d6ddc538b9

Stanislav

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy

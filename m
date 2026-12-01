Delivery-date: Tue, 01 Dec 2026 10:27:35 +0100
Received: from mx1.white.stw.pengutronix.de ([185.203.200.13])
	by lore.white.stw.pengutronix.de with esmtps  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <barebox-bounces+lore=pengutronix.de@lists.infradead.org>)
	id 1xYK97-005AXB-1J
	for lore@lore.pengutronix.de;
	Tue, 01 Dec 2026 10:27:35 +0100
Received: from bombadil.infradead.org (bombadil.infradead.org [IPv6:2607:7c80:54:3::133])
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPS id D88E7201E6E
	for <lore@pengutronix.de>; Tue, 01 Dec 2026 10:27:32 +0100 (CET)
Authentication-Results: mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=TCSiRjsq;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="Yv/G96u0";
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796117253;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:list-id:list-help:
	 list-unsubscribe:list-subscribe:list-post:dkim-signature;
	bh=5zcWQj+eFJoX9rSFeUZFSyT9BqnF7O1rNlVz+qHi1pg=;
	b=Dp2qmXYNg78+KpUcZLDeSsp66gqtkXR4gP9cJxVOJZ/jwPBN0f2fWXngBgbLL1jXS19G7P
	8iJA/gNPaO2SkC4qMn1fTxIjmo4G+J2j/yGMyv0rbkHAqDj1cKvOVbC+pCgatEb808PuaT
	H9Gpjp35gIFpqI7u1itYkfZCyRsooKOOgFbzFzmHie6Im79X1gsp+f4otkuh63L7izKmNI
	yD3uKBgIO6N2OumVzmJMbB+lcFmYyt1xARz0wkElc2QPO9hXm2EIzJoYpoE60eyGVQQfQ5
	zBfYMZ7ZZ3Tb+hNJdMLa6JijWEB8ze7aEGhMkUtqOYXlW5nq/e+KMVH6LlrHkw==
ARC-Authentication-Results: i=2;
	mx1.white.stw.pengutronix.de;
	dkim=pass header.d=lists.infradead.org header.s=bombadil.20210309 header.b=TCSiRjsq;
	dkim=pass header.d=gmail.com header.s=20260707 header.b="Yv/G96u0";
	spf=pass (mx1.white.stw.pengutronix.de: domain of "barebox-bounces+lore=pengutronix.de@lists.infradead.org" designates 2607:7c80:54:3::133 as permitted sender) smtp.mailfrom="barebox-bounces+lore=pengutronix.de@lists.infradead.org";
	dmarc=pass (policy=none) header.from=gmail.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; s=20260414; d=pengutronix.de; t=1796117253; a=rsa-sha256;
	cv=pass;
	b=dgueyTZChmg36fQhRZH/6TGYbdNZnhYmqZpAMU1AncwZycxC+va5rTbP58YJ1VTE7DFhUF
	ncMmhjK8M7/OFFMiGUzpjIXzISUsTRqw6YYrYl8vJDnK+CK8InL99xrAFFp/KzT0qcroXq
	pqUAeSPyKtclNnoaqPI36BoEsRj6tmsDLtQc+u4GH3ODVAKXYEhj7xo9swVgM/RmSNAhXO
	hcBnrGRA05Q3SB8xnRPi3KH3qnAeIIizE326eL2f0T7mkqdcbAy7PCXxXxbSUb0hpRUi3d
	80SmrZJoRKlYvPhreN048O70cGV7crSLGoxHrFB44BReGi/awd4xKn+eaSYovA==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5zcWQj+eFJoX9rSFeUZFSyT9BqnF7O1rNlVz+qHi1pg=; b=TCSiRjsqMvvT/fkNyg2nRUtWhg
	xpmuCORQ2UtYXYbJc5BN+dert1BsK8AIvycflwSxd9fLJZZhbAVglM1IHTKKJJGxsK04QGSOgk5Ne
	uzd/N85sKWtjGtyYfT9b/LeGufTYQUj3qd9nJ9zPW+OWgNEkDaqXHkIBwJe7+LnA4FqLFPgdQzdz7
	KUdfFPmEAVVek8LMZd8SKuZoltitLnyWv6Bl4SLKTuSNNYvEa/f8bu5q0H32UCgAmRbMqDNzdBmsn
	U/B3pc03VeKf98kvYegKv7ShzQ2g3WUQl1O6uREIYcRTU4Eg61os1haFvEZf0LwMj3mTR1P84/m5u
	On2se/MA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYK86-00000007Bre-3dly;
	Tue, 01 Dec 2026 09:26:30 +0000
Received: from mail-dl1-x122a.google.com ([2607:f8b0:4864:20::122a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYK7y-00000007Br0-3tBw
	for barebox@lists.infradead.org;
	Tue, 01 Dec 2026 09:26:28 +0000
Received: by mail-dl1-x122a.google.com with SMTP id a92af1059eb24-1b5b910c838so1627385c88.1
        for <barebox@lists.infradead.org>; Tue, 01 Dec 2026 01:26:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796117182; cv=none;
        d=google.com; s=arc-20260327;
        b=jYPDcw1ce5N11bNQs0spf6uF8E7yBOxoEvpi7XhiH25E90ML9NDuQEzjKVsLW2A14J
         +oocfjCe3UZQ3eTdmsGZpTM33itMxKfJ7zqFD0IT7SkRNU4710ojbmnghXL9KOxRGgy6
         RhhPAQlBGjWEvcBE/E32Z5Chk+91Eo3ihXCzKfPd4NAY0ogYPClL3bjl+sAbFGk4uOBF
         Rbby7DdGcmLcbIVh85WUdJmj6EOu2N91ow4EyYsxoW3hFkch/6xvVqPRnk4KAzMnCRQk
         Xh9fyQm03ePSWOVKlWxOL67+v7MlmyePJBOeGtju7kkv0EyOm7d4a5f0AiOPuJ/TvlCk
         56Jw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5zcWQj+eFJoX9rSFeUZFSyT9BqnF7O1rNlVz+qHi1pg=;
        fh=VPA67by2PzCStSjJZ4qipiywkvFSSPaFMdLQgUNzQBQ=;
        b=Y9hJlWnsta6oNSF3OmFif4hlWDlH9RVENtoXUQE8Jxq7QU/PVWnkw6X7qpHMrY+3Na
         r2MvYIQ5FWdy5Vz6Qzpk5vOFjnJ0zuiX4daMN6a9B5YW0zKvxjRaMZ6byS7INlZRUYJv
         yKdHt0DZYPuKBBwDIUk9dw59EFSTRIC24PT6PpxxJ5Ghs1TTUZKT9BgrJD/Cq4FeN7M3
         zKl4tSg2xxYxkeGQp9bravHuV6kEj1ZjubqSLyuSGgEEznRiNTvjsnMDb0czeLex9mtf
         77jF6tsq2VM8onjwEnO+8NNEnL7I8Xdiup8acSiohyOpw24Fg/tlW1X+M4oKC2Xe8vlK
         SPEQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796117182; x=1796721982; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:in-reply-to:references:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5zcWQj+eFJoX9rSFeUZFSyT9BqnF7O1rNlVz+qHi1pg=;
        b=Yv/G96u0Olq++hzaqV/oLsV/Qw4HO4nGdU1Wzs/7O6KzHlqrpFEeAgOUR3A9eyWs2K
         UHM89azk+ZtokOdrskm7nSMOhSL7pQYGMRbJy58BiXeTr7PT6fDr5aWlebGL4zeu4zTd
         dgIeb+/yDDK/NOxrHbhACPbNphfkMyY2yJ+aSRmKXpBQX+hGPUyQJvf+H2G1VnEYorMT
         CUBiNf4H9WEmz3a+93T6INrJnSN8s2zXcUfrN8lh3UNDCCm+tRX26ReniUqSLY5ndvIs
         3u+kCzuaBRSM1r6mqPLJmj78ioeEOx5/46I5axUP25qFa3Zr1PCkLoOFRXrUGy1/x/N5
         rFnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796117182; x=1796721982;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:in-reply-to:references:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5zcWQj+eFJoX9rSFeUZFSyT9BqnF7O1rNlVz+qHi1pg=;
        b=zBKF2y138doYgsHIM5gpwZ+LZxTn/RF9uHHUohJiirG3wCR5TOvRNSJQllyU5YIbyZ
         7NyPGO6VGVhRiif4ensqbcqsVXVB05SSSYstIsAcSBERXkJuW26vY3u6iH/tNkBZO60t
         /deQuLYEoWVv4WmhYalWHHq1/jmHQt1YDqrjFPQzD/0cnlTobjWtFdqZ329IAOppcP6n
         8uoqC6doEHMa1NJSngQEc9Y+x5LZfNqAhZo6QbW0NXN6Xoc4sFIb15AXafxrVhn6goYi
         HymNZjHXdiLBzft4UjIP9CGNAdijvWh2dRlHZ7tBrzy5V6bMo5f9hE5/vmxkhwzM13Uo
         4ZVA==
X-Gm-Message-State: APuU4Z/hsULhXYeH9ZSGHya9Nqq8ht/L5CJeZqaDq6wmPcU8JYOG7nG4
	8kvAWfHLi6aFa9TVRqVA995NsAJ8b/SVRQ0VEjhKoy7qZZD2QQSoTAvRQp+CyG1q1hBfs6soiRj
	dHSwOSocM6R558CqVz30jdM8IlvVPJpK3SYF+JxA=
X-Gm-Gg: AZFdTZdgfy++D3OFIiNZrsB4paYJ1NMdRd93JDIfMDfs1xK8TFlFKqg1sK+aYGoVejL
	8n+71lbDZruZ7ciuabVcaLl882a6V6SMSrzUy16XUyqNNkrj57hHa/XKZBGFGwYSRruUYfgVPyx
	ZyBqcvFbmotJrCxS1HEFTDJYOqMm+tW1pbhLKyxdPIEZNERK6jAQ5YVmIcAK8fqy69a/ra8ueES
	06Sj6/kUnnHGmQCv+zKNpwItY4+HXLXw+ARHjCEbKg76wWQe6QvLd9vnaSBte02tO7/8rZGDiDX
	Y+ePlfgKHpo0XnvD3WhZHGCGRyl9jyI+q9wsCainXeCa4mglPARedI/tKtJRnAM8Zin/+mtQ90Y
	kIfzANxiQ08wFuI8Fr3nnGxiOKw1RE5+Au8Jg
X-Received: by 2002:a05:701b:4513:20b0:14a:d8fe:3390 with SMTP id
 a92af1059eb24-1b5568cf65bmr34163645c88.32.1796117182029; Tue, 01 Dec 2026
 01:26:22 -0800 (PST)
MIME-Version: 1.0
References: <20261201090911.125085-1-eagle.alexander923@gmail.com>
In-Reply-To: <20261201090911.125085-1-eagle.alexander923@gmail.com>
From: Alexander Shiyan <eagle.alexander923@gmail.com>
Date: Tue, 1 Dec 2026 12:26:10 +0300
X-Gm-Features: Aa3M54q5NFJWi6BqwiZCK3IJQpRDc_AqIv8aKOm7WCrf3z99AJm9wcBFvMnXtrU
Message-ID: <CAP1tNvRFdSt-JxSjq=z--Qn74UEvetYMsC0KDi6yfZCwEhtU1g@mail.gmail.com>
Subject: Re: [PATCH] x86: define _end in the EFI linker scripts
To: barebox@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_012626_569863_C79D16B6 
X-CRM114-Status: GOOD (  14.83  )
X-Spam-Score: -1.9 (-)
X-Spam-Report: Spam detection software, running on the system "bombadil.infradead.org",
 has NOT identified this incoming email as spam.  The original
 message has been attached to this so you can view it or label
 similar future email.  If you have any questions, see
 the administrator of that system for details.
 
 Content preview:  Please drop this one. вт, 1 дек. 2026 г. в 12:09, Alexander
    Shiyan : > > common/kallsyms.c uses _end as the fallback symbol end for the
    last > symbol in the kallsyms table, and the X86 architecture selects > HAS_KA
    [...] 
 
 Content analysis details:   (-1.9 points, 5.0 required)
 
  pts rule name              description
 ---- ---------------------- --------------------------------------------------
  0.0 SPF_HELO_NONE          SPF: HELO does not publish an SPF Record
 -0.0 SPF_PASS               SPF: sender matches SPF record
 -0.1 DKIM_VALID_AU          Message has a valid DKIM or DK signature from author's
                             domain
 -0.1 DKIM_VALID             Message has at least one valid DKIM or DK signature
 -0.1 DKIM_VALID_EF          Message has a valid DKIM or DK signature from
                             envelope-from domain
  0.1 DKIM_SIGNED            Message has a DKIM or DK signature, not necessarily valid
 -1.9 BAYES_00               BODY: Bayes spam probability is 0 to 1%
                             [score: 0.0000]
  0.2 FREEMAIL_ENVFROM_END_DIGIT Envelope-from freemail username ends in
                             digit
                             [eagle.alexander923(at)gmail.com]
  0.0 FREEMAIL_FROM          Sender email is commonly abused enduser mail provider
                             [eagle.alexander923(at)gmail.com]
 -0.0 DMARC_PASS             DMARC pass policy
 -0.0 RCVD_IN_DNSWL_NONE     RBL: Sender listed at https://www.dnswl.org/, no
                             trust
                             [2607:f8b0:4864:20:0:0:0:122a listed in]
                             [list.dnswl.org]
X-BeenThere: barebox@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <barebox.lists.infradead.org>
List-Unsubscribe: <http://lists.infradead.org/mailman/options/barebox>,
 <mailto:barebox-request@lists.infradead.org?subject=unsubscribe>
List-Archive: <http://lists.infradead.org/pipermail/barebox/>
List-Post: <mailto:barebox@lists.infradead.org>
List-Help: <mailto:barebox-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/barebox>,
 <mailto:barebox-request@lists.infradead.org?subject=subscribe>
Sender: "barebox" <barebox-bounces@lists.infradead.org>
X-Stat-Signature: tdyn944q8sn7wp1136u6uyip3ofxsh1c
X-Spamd-Result: default: False [-8.91 / 15.00];
	BAYES_HAM(-3.00)[99.99%];
	DWL_DNSWL_MED(-2.00)[infradead.org:dkim];
	ARC_ALLOW(-1.00)[google.com:s=arc-20260327:i=1];
	KNOWN_LIST_ID(-1.00)[barebox.lists.infradead.org];
	RCVD_DKIM_ARC_DNSWL_MED(-0.50)[];
	DMARC_POLICY_ALLOW(-0.50)[gmail.com,none];
	R_DKIM_ALLOW(-0.20)[lists.infradead.org:s=bombadil.20210309,gmail.com:s=20260707];
	R_SPF_ALLOW(-0.20)[+mx:c];
	MAILLIST(-0.20)[mailman];
	RCVD_IN_DNSWL_MED(-0.20)[2607:7c80:54:3::133:from];
	MIME_GOOD(-0.10)[text/plain];
	HAS_LIST_UNSUB(-0.01)[];
	FORGED_SENDER_MAILLIST(0.00)[];
	RCVD_TLS_LAST(0.00)[];
	RCVD_COUNT_THREE(0.00)[3];
	RCPT_COUNT_ONE(0.00)[1];
	MIME_TRACE(0.00)[0:+];
	RECEIVED_HELO_LOCALHOST(0.00)[];
	ARC_SIGNED(0.00)[pengutronix.de:s=20260414:i=2];
	FREEMAIL_FROM(0.00)[gmail.com];
	TAGGED_FROM(0.00)[lore=pengutronix.de];
	FORGED_RECIPIENTS_MAILLIST(0.00)[];
	RCVD_IN_DNSWL_NONE(0.00)[2607:f8b0:4864:20::122a:received];
	TO_DN_NONE(0.00)[];
	FROM_NEQ_ENVFROM(0.00)[eaglealexander923@gmail.com,barebox-bounces@lists.infradead.org];
	FROM_HAS_DN(0.00)[];
	DKIM_TRACE(0.00)[lists.infradead.org:+,gmail.com:+];
	PREVIOUSLY_DELIVERED(0.00)[barebox@lists.infradead.org];
	NEURAL_HAM(-0.00)[-1.000];
	MID_RHS_MATCH_FROMTLD(0.00)[];
	MISSING_XM_UA(0.00)[];
	ASN(0.00)[asn:7247, ipnet:2607:7c80:54::/48, country:US];
	DWL_DNSWL_NONE(0.00)[gmail.com:dkim]
X-Rspamd-Action: no action
X-Rspamd-Server: mx1
X-Rspamd-Queue-Id: D88E7201E6E

Please drop this one.

=D0=B2=D1=82, 1 =D0=B4=D0=B5=D0=BA. 2026=E2=80=AF=D0=B3. =D0=B2 12:09, Alex=
ander Shiyan <eagle.alexander923@gmail.com>:
>
> common/kallsyms.c uses _end as the fallback symbol end for the last
> symbol in the kallsyms table, and the X86 architecture selects
> HAS_KALLSYMS unconditionally. The x86 EFI linker scripts, however, only
> define __bss_stop and _edata, so any x86_64 build with CONFIG_KALLSYMS
> enabled fails to link:
>
>   ld: common/kallsyms.o: in function `get_symbol_pos':
>   kallsyms.c:(.text+0x1e6): undefined reference to `_end'
>
> The other architectures all end their linker script with _end, so add it
> to both the 64-bit and the 32-bit EFI script for consistency.
>
> Fixes: d44fdb7d9b85 ("x86: drop legacy (PC BIOS) boot in favor of EFI")
> Signed-off-by: Alexander Shiyan <eagle.alexander923@gmail.com>
> ---
>  arch/x86/mach-efi/elf_ia32_efi.lds.S   | 1 +
>  arch/x86/mach-efi/elf_x86_64_efi.lds.S | 1 +
>  2 files changed, 2 insertions(+)
>
> diff --git a/arch/x86/mach-efi/elf_ia32_efi.lds.S b/arch/x86/mach-efi/elf=
_ia32_efi.lds.S
> index 0a3b6ef947..6f7dc3f551 100644
> --- a/arch/x86/mach-efi/elf_ia32_efi.lds.S
> +++ b/arch/x86/mach-efi/elf_ia32_efi.lds.S
> @@ -88,4 +88,5 @@ SECTIONS
>         }
>
>         .comment 0 : { *(.comment) }
> +       _end =3D .;
>  }
> diff --git a/arch/x86/mach-efi/elf_x86_64_efi.lds.S b/arch/x86/mach-efi/e=
lf_x86_64_efi.lds.S
> index ed2ddd5248..fde296e571 100644
> --- a/arch/x86/mach-efi/elf_x86_64_efi.lds.S
> +++ b/arch/x86/mach-efi/elf_x86_64_efi.lds.S
> @@ -82,4 +82,5 @@ SECTIONS
>         }
>
>         .comment 0 : { *(.comment) }
> +       _end =3D .;
>  }
> --
> 2.54.0
>


